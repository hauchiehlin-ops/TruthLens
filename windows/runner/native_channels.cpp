#include "native_channels.h"

#include <flutter/standard_method_codec.h>
#include <winrt/Windows.Foundation.Collections.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.Globalization.h>
#include <winrt/Windows.Graphics.Imaging.h>
#include <winrt/Windows.Media.Ocr.h>
#include <winrt/Windows.Storage.Streams.h>
#include <winrt/Windows.Storage.h>

#include <algorithm>
#include <stdexcept>
#include <string>
#include <thread>
#include <vector>

namespace {

using flutter::EncodableList;
using flutter::EncodableMap;
using flutter::EncodableValue;
using flutter::MethodCall;
using flutter::MethodResult;

struct OcrCompletion {
  std::unique_ptr<MethodResult<EncodableValue>> result;
  bool ok = false;
  std::string text;
  std::string error_code;
  std::string error_message;
};

std::wstring Utf8ToWide(const std::string& utf8) {
  if (utf8.empty()) return std::wstring();
  const int size = MultiByteToWideChar(CP_UTF8, 0, utf8.data(),
                                       static_cast<int>(utf8.size()), nullptr, 0);
  std::wstring wide(size, L'\0');
  MultiByteToWideChar(CP_UTF8, 0, utf8.data(), static_cast<int>(utf8.size()),
                      wide.data(), size);
  return wide;
}

// 依語言提示挑選第一個已安裝 OCR 語言套件的引擎；都沒有時改用使用者設定檔語言。
winrt::Windows::Media::Ocr::OcrEngine CreateEngine(
    const std::vector<std::string>& languages) {
  using winrt::Windows::Globalization::Language;
  using winrt::Windows::Media::Ocr::OcrEngine;
  for (const auto& tag : languages) {
    try {
      Language language(winrt::hstring(Utf8ToWide(tag)));
      if (OcrEngine::IsLanguageSupported(language)) {
        if (auto engine = OcrEngine::TryCreateFromLanguage(language)) {
          return engine;
        }
      }
    } catch (...) {
      // 無效的語言標籤：略過，試下一個。
    }
  }
  return OcrEngine::TryCreateFromUserProfileLanguages();
}

std::string RecognizeFile(const std::string& path,
                          const std::vector<std::string>& languages) {
  using namespace winrt::Windows::Graphics::Imaging;
  using namespace winrt::Windows::Storage;
  using winrt::Windows::Media::Ocr::OcrEngine;

  auto engine = CreateEngine(languages);
  if (!engine) {
    throw std::runtime_error("no_ocr_language");
  }

  auto file =
      StorageFile::GetFileFromPathAsync(winrt::hstring(Utf8ToWide(path))).get();
  auto stream = file.OpenAsync(FileAccessMode::Read).get();
  auto decoder = BitmapDecoder::CreateAsync(stream).get();

  // OcrEngine 有最大影像邊長限制；超過時等比例縮小。
  const uint32_t max_dimension = OcrEngine::MaxImageDimension();
  uint32_t width = decoder.PixelWidth();
  uint32_t height = decoder.PixelHeight();
  BitmapTransform transform;
  if (width > max_dimension || height > max_dimension) {
    const double scale = static_cast<double>(max_dimension) /
                         static_cast<double>((std::max)(width, height));
    transform.ScaledWidth(static_cast<uint32_t>(width * scale));
    transform.ScaledHeight(static_cast<uint32_t>(height * scale));
  }

  auto bitmap = decoder
                    .GetSoftwareBitmapAsync(
                        BitmapPixelFormat::Bgra8, BitmapAlphaMode::Premultiplied,
                        transform, ExifOrientationMode::RespectExifOrientation,
                        ColorManagementMode::DoNotColorManage)
                    .get();
  auto ocr_result = engine.RecognizeAsync(bitmap).get();

  // 逐行輸出，保留換行，與 Vision／ML Kit 的回傳格式一致。
  std::wstring text;
  for (const auto& line : ocr_result.Lines()) {
    if (!text.empty()) text += L"\n";
    text += line.Text().c_str();
  }
  return winrt::to_string(winrt::hstring(text));
}

std::vector<std::string> ReadLanguages(const EncodableMap& args) {
  std::vector<std::string> languages;
  auto it = args.find(EncodableValue("languages"));
  if (it == args.end()) return languages;
  if (const auto* list = std::get_if<EncodableList>(&it->second)) {
    for (const auto& item : *list) {
      if (const auto* tag = std::get_if<std::string>(&item)) {
        languages.push_back(*tag);
      }
    }
  }
  return languages;
}

}  // namespace

NativeChannels::NativeChannels(flutter::BinaryMessenger* messenger, HWND window)
    : window_(window) {
  const auto& codec = flutter::StandardMethodCodec::GetInstance();

  ocr_channel_ =
      std::make_unique<Channel>(messenger, "com.omnitrace/ocr", &codec);
  ocr_channel_->SetMethodCallHandler(
      [this](const MethodCall<EncodableValue>& call,
             std::unique_ptr<MethodResult<EncodableValue>> result) {
        if (call.method_name() == "ping") {
          result->Success(EncodableValue(true));
          return;
        }
        if (call.method_name() != "recognize") {
          result->NotImplemented();
          return;
        }
        const auto* args = std::get_if<EncodableMap>(call.arguments());
        const EncodableValue* path_value = nullptr;
        if (args) {
          auto it = args->find(EncodableValue("path"));
          if (it != args->end()) path_value = &it->second;
        }
        const auto* path =
            path_value ? std::get_if<std::string>(path_value) : nullptr;
        if (!path) {
          result->Error("bad_args", "Missing image path");
          return;
        }

        auto* completion = new OcrCompletion();
        completion->result = std::move(result);
        const std::string image_path = *path;
        const std::vector<std::string> languages = ReadLanguages(*args);
        const HWND target = window_;
        std::thread([completion, image_path, languages, target]() {
          winrt::init_apartment(winrt::apartment_type::multi_threaded);
          try {
            completion->text = RecognizeFile(image_path, languages);
            completion->ok = true;
          } catch (const winrt::hresult_error& e) {
            completion->error_code = "ocr_failed";
            completion->error_message = winrt::to_string(e.message());
          } catch (const std::exception& e) {
            completion->error_code = std::string(e.what()) == "no_ocr_language"
                                         ? "no_ocr_language"
                                         : "ocr_failed";
            completion->error_message = e.what();
          }
          winrt::uninit_apartment();
          if (!PostMessage(target, kOcrCompleteMessage, 0,
                           reinterpret_cast<LPARAM>(completion))) {
            // 視窗已關閉：無人可回覆，直接釋放。
            delete completion;
          }
        }).detach();
      });

  device_channel_ =
      std::make_unique<Channel>(messenger, "com.omnitrace/device", &codec);
  device_channel_->SetMethodCallHandler(
      [](const MethodCall<EncodableValue>& call,
         std::unique_ptr<MethodResult<EncodableValue>> result) {
        if (call.method_name() == "physicalMemoryMb") {
          MEMORYSTATUSEX status{};
          status.dwLength = sizeof(status);
          if (GlobalMemoryStatusEx(&status)) {
            result->Success(EncodableValue(
                static_cast<int64_t>(status.ullTotalPhys / (1024 * 1024))));
          } else {
            result->Success();
          }
          return;
        }
        result->NotImplemented();
      });
}

NativeChannels::~NativeChannels() = default;

bool NativeChannels::HandleMessage(UINT message, LPARAM lparam) {
  if (message != kOcrCompleteMessage) return false;
  std::unique_ptr<OcrCompletion> completion(
      reinterpret_cast<OcrCompletion*>(lparam));
  if (completion->ok) {
    completion->result->Success(EncodableValue(completion->text));
  } else {
    completion->result->Error(completion->error_code,
                              completion->error_message);
  }
  return true;
}

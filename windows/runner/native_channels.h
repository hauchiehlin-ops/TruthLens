#ifndef RUNNER_NATIVE_CHANNELS_H_
#define RUNNER_NATIVE_CHANNELS_H_

#include <flutter/binary_messenger.h>
#include <flutter/encodable_value.h>
#include <flutter/method_channel.h>
#include <windows.h>

#include <memory>

// 與 iOS／macOS／Android 相同的兩條 MethodChannel：
//   com.omnitrace/ocr    → ping / recognize（Windows.Media.Ocr，系統內建、離線）
//   com.omnitrace/device → physicalMemoryMb（GlobalMemoryStatusEx）
//
// OCR 透過 WinRT 非同步 API 執行，必須離開 UI（STA）執行緒；完成後以
// PostMessage 把結果送回視窗訊息迴圈，在平台執行緒上回覆 Dart。
class NativeChannels {
 public:
  // 視窗訊息：wparam 未使用，lparam 為 OcrCompletion*（由接收端釋放）。
  static constexpr UINT kOcrCompleteMessage = WM_APP + 0x51;

  NativeChannels(flutter::BinaryMessenger* messenger, HWND window);
  ~NativeChannels();

  // 由 FlutterWindow::MessageHandler 呼叫；處理了該訊息則回傳 true。
  bool HandleMessage(UINT message, LPARAM lparam);

 private:
  using Channel = flutter::MethodChannel<flutter::EncodableValue>;

  std::unique_ptr<Channel> ocr_channel_;
  std::unique_ptr<Channel> device_channel_;
  HWND window_;
};

#endif  // RUNNER_NATIVE_CHANNELS_H_

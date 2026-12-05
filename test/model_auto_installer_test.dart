import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:omnitrace/core/detection/device_capabilities.dart';
import 'package:omnitrace/core/detection/model_auto_installer.dart';
import 'package:omnitrace/core/detection/model_catalog.dart';
import 'package:omnitrace/core/detection/model_catalog_service.dart';
import 'package:omnitrace/core/detection/model_manager.dart';
import 'package:omnitrace/core/services/preferences_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNetwork implements NetworkProbe {
  NetworkKind kind;
  final _controller = StreamController<NetworkKind>.broadcast();
  _FakeNetwork(this.kind);

  @override
  Future<NetworkKind> current() async => kind;

  @override
  Stream<NetworkKind> get changes => _controller.stream;

  void switchTo(NetworkKind next) {
    kind = next;
    _controller.add(next);
  }
}

const _size = 2048;

Map<String, dynamic> _variant(
  String id, {
  String install = 'auto',
  int minRamMb = 2048,
  List<String> languages = const ['en'],
  String? sha256,
  String version = '1.0',
}) => {
  'id': id,
  'name': id,
  'backend': 'transformer',
  'languages': languages,
  'quant': 'int8',
  'size_bytes': _size,
  'min_ram_mb': minRamMb,
  'tier': 'low',
  'install': install,
  'url': 'https://models.test/$id.onnx',
  'version': version,
  'sha256': ?sha256,
};

String _sha(List<int> bytes) => sha256.convert(bytes).toString();

void main() {
  late Directory tmp;
  late PreferencesService prefs;
  late List<int> payload;
  late Map<String, dynamic> catalogJson;
  late List<String> downloaded;

  http.Client client() => MockClient((req) async {
    if (req.url.toString() == ModelCatalogService.remoteUrl) {
      return http.Response(jsonEncode(catalogJson), 200);
    }
    downloaded.add(req.url.pathSegments.last);
    return http.Response.bytes(payload, 200);
  });

  ModelAutoInstaller installer(
    ModelManager manager,
    _FakeNetwork network, {
    int ramMb = 8192,
  }) => ModelAutoInstaller(
    modelManager: manager,
    catalogService: ModelCatalogService(client: client()),
    prefs: prefs,
    network: network,
    detectDevice: () async => DeviceCapabilities(
      totalRamMb: ramMb,
      processors: 8,
      platform: 'ios',
      ramMeasured: true,
    ),
  );

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = PreferencesService();
    await prefs.load();
    tmp = Directory.systemTemp.createTempSync('truthlens_auto_');
    payload = List.filled(_size, 7);
    downloaded = [];
    catalogJson = {
      'models': [
        {
          'role': 'transformer',
          'name': 'Detector',
          'variants': [
            _variant('en-detector'),
            _variant('zh-detector', languages: ['zh']),
            _variant('big-heavy', minRamMb: 16384),
          ],
        },
        {
          'role': 'statistical',
          'name': 'Perplexity',
          'variants': [
            _variant(
              'qwen-large',
              install: 'optional',
              languages: ['en', 'zh', 'multi'],
            ),
          ],
        },
      ],
    };
  });

  tearDown(() {
    if (tmp.existsSync()) tmp.deleteSync(recursive: true);
  });

  test('Wi‑Fi 下自動安裝所有必要模型，不安裝選用與裝置跑不動的模型', () async {
    final manager = ModelManager(modelsDir: tmp, client: client());
    final auto = installer(manager, _FakeNetwork(NetworkKind.unmetered));

    await auto.start();

    expect(manager.isVariantInstalled('transformer', 'en-detector'), isTrue);
    expect(manager.isVariantInstalled('transformer', 'zh-detector'), isTrue);
    expect(manager.isVariantInstalled('transformer', 'big-heavy'), isFalse);
    expect(manager.isVariantInstalled('statistical', 'qwen-large'), isFalse);
    expect(auto.pending, isEmpty);
    expect(auto.isRunning, isFalse);
  });

  test('行動網路下先詢問一次；同意後才下載', () async {
    final manager = ModelManager(modelsDir: tmp, client: client());
    final network = _FakeNetwork(NetworkKind.cellular);
    final auto = installer(manager, network);

    await auto.start();
    expect(auto.needsCellularConsent, isTrue);
    expect(downloaded, isEmpty);

    await auto.setCellularConsent(true);
    expect(manager.isVariantInstalled('transformer', 'en-detector'), isTrue);
    expect(prefs.cellularModelDownloadAllowed, isTrue);
  });

  test('婉拒行動網路下載後，連上 Wi‑Fi 自動開始', () async {
    final manager = ModelManager(modelsDir: tmp, client: client());
    final network = _FakeNetwork(NetworkKind.cellular);
    final auto = installer(manager, network);

    await auto.start();
    await auto.setCellularConsent(false);
    expect(downloaded, isEmpty);

    network.switchTo(NetworkKind.unmetered);
    await pumpEventQueue();
    while (auto.isRunning) {
      await Future<void>.delayed(const Duration(milliseconds: 10));
    }
    expect(manager.isVariantInstalled('transformer', 'en-detector'), isTrue);
  });

  test('catalog 換了模型檔（sha256 不同）時自動更新已安裝的模型', () async {
    final first = _sha(payload);
    (catalogJson['models'] as List)[0]['variants'] = [
      _variant('en-detector', sha256: first),
    ];
    (catalogJson['models'] as List).removeAt(1);
    var manager = ModelManager(modelsDir: tmp, client: client());
    await installer(manager, _FakeNetwork(NetworkKind.unmetered)).start();
    expect(manager.isVariantInstalled('transformer', 'en-detector'), isTrue);

    payload = List.filled(_size, 9);
    (catalogJson['models'] as List)[0]['variants'] = [
      _variant('en-detector', sha256: _sha(payload)),
    ];
    downloaded.clear();
    manager = ModelManager(modelsDir: tmp, client: client());
    await manager.refreshInstallStates();
    final catalog = ModelCatalog.fromJson(catalogJson);
    expect(
      manager.hasUpdate('transformer', catalog.forRole('transformer')!.variants.first),
      isTrue,
    );

    await installer(manager, _FakeNetwork(NetworkKind.unmetered)).start();
    expect(downloaded, ['en-detector.onnx']);
    expect(
      manager.hasUpdate('transformer', catalog.forRole('transformer')!.variants.first),
      isFalse,
    );
  });

  test('選用模型只依語言詢問；婉拒後不再詢問，同意後在背景安裝', () async {
    final manager = ModelManager(modelsDir: tmp, client: client());
    final auto = installer(manager, _FakeNetwork(NetworkKind.unmetered));
    await auto.start();

    final offers = auto.optionalOffers('ja');
    expect(offers.map((o) => o.variant.id), ['qwen-large']);

    await auto.declineOptional(offers.single);
    expect(auto.optionalOffers('ja'), isEmpty);

    await auto.installOptional(offers.single);
    expect(manager.isVariantInstalled('statistical', 'qwen-large'), isTrue);
  });

  test('catalog 未標示時，超過 300MB 的模型視為選用', () {
    expect(
      InstallPolicy.parse(null, sizeBytes: 512 * 1024 * 1024),
      InstallPolicy.optional,
    );
    expect(
      InstallPolicy.parse(null, sizeBytes: 100 * 1024 * 1024),
      InstallPolicy.auto,
    );
    expect(
      InstallPolicy.parse('auto', sizeBytes: 512 * 1024 * 1024),
      InstallPolicy.auto,
    );
  });
}

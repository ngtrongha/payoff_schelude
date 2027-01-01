import 'dart:convert';

import 'package:car_payoff_tracker/core/services/app_update_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  group('AppUpdateService.compareSemVer', () {
    test('compares versions accurately ignoring v prefix and metadata', () {
      expect(AppUpdateService.compareSemVer('1.2.0', '1.1.0'), greaterThan(0));
      expect(AppUpdateService.compareSemVer('v1.1.0', '1.1.0'), 0);
      expect(AppUpdateService.compareSemVer('1.1.0+2', '1.1.0'), 0);
      expect(AppUpdateService.compareSemVer('1.10.0', '1.2.0'), greaterThan(0));
      expect(AppUpdateService.compareSemVer('1.0.9', '1.1.0'), lessThan(0));
      expect(AppUpdateService.compareSemVer('1.2', '1.2.0'), 0);
    });
  });

  group('AppUpdateService.checkForUpdate', () {
    test('picks .apk asset URL and sets hasUpdate true when newer', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode({
            'tag_name': 'v1.2.0',
            'body': 'Bổ sung gợi ý sạc pin',
            'html_url':
                'https://github.com/ngtrongha/payoff_schelude/releases/tag/v1.2.0',
            'published_at': '2026-12-30T01:00:00Z',
            'assets': [
              {
                'name': 'checksums.txt',
                'browser_download_url': 'https://example.com/checksums.txt',
              },
              {
                'name': 'SachNoXe-release.apk',
                'browser_download_url':
                    'https://example.com/SachNoXe-release.apk',
              },
            ],
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final service = AppUpdateService(client: client);
      final info = await service.checkForUpdate(
        currentVersionOverride: '1.1.0',
      );

      expect(info, isNotNull);
      expect(info!.hasUpdate, isTrue);
      expect(info.tagName, 'v1.2.0');
      expect(info.latestVersion, '1.2.0');
      expect(
        info.downloadUrl.toString(),
        'https://example.com/SachNoXe-release.apk',
      );
      expect(info.releaseNotes, 'Bổ sung gợi ý sạc pin');
    });

    test('sets hasUpdate false when remote version is same or older', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode({
            'tag_name': 'v1.1.0',
            'body': '',
            'html_url':
                'https://github.com/ngtrongha/payoff_schelude/releases/tag/v1.1.0',
            'assets': <dynamic>[],
          }),
          200,
        );
      });

      final service = AppUpdateService(client: client);
      final info = await service.checkForUpdate(
        currentVersionOverride: '1.1.0',
      );

      expect(info, isNotNull);
      expect(info!.hasUpdate, isFalse);
      expect(
        info.downloadUrl.toString(),
        'https://github.com/ngtrongha/payoff_schelude/releases/tag/v1.1.0',
      );
    });

    test('falls back to html_url when no .apk asset is present', () async {
      final client = MockClient((_) async {
        return http.Response(
          jsonEncode({
            'tag_name': 'v2.0.0',
            'body': 'Major release',
            'html_url':
                'https://github.com/ngtrongha/payoff_schelude/releases/tag/v2.0.0',
            'assets': [
              {
                'name': 'notes.txt',
                'browser_download_url': 'https://example.com/notes.txt',
              },
            ],
          }),
          200,
        );
      });

      final service = AppUpdateService(client: client);
      final info = await service.checkForUpdate(
        currentVersionOverride: '1.1.0',
      );

      expect(info, isNotNull);
      expect(info!.hasUpdate, isTrue);
      expect(info.downloadUrl, info.releasePageUrl);
    });

    test('returns null on 404 (no releases yet)', () async {
      final client = MockClient((_) async => http.Response('Not Found', 404));
      final service = AppUpdateService(client: client);
      expect(await service.checkForUpdate(), isNull);
    });

    test('throws Exception on non-200 server error', () async {
      final client = MockClient((_) async => http.Response('Error', 500));
      final service = AppUpdateService(client: client);
      await expectLater(service.checkForUpdate(), throwsException);
    });
  });
}

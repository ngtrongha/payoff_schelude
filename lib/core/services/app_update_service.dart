import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

/// Metadata for the latest GitHub Release of Sạch Nợ Xe.
class AppUpdateInfo {
  const AppUpdateInfo({
    required this.currentVersion,
    required this.latestVersion,
    required this.tagName,
    required this.releaseNotes,
    required this.downloadUrl,
    required this.releasePageUrl,
    this.publishedAt,
  });

  final String currentVersion;
  final String latestVersion;
  final String tagName;
  final String releaseNotes;
  final Uri downloadUrl;
  final Uri releasePageUrl;
  final DateTime? publishedAt;

  bool get hasUpdate =>
      AppUpdateService.compareSemVer(latestVersion, currentVersion) > 0;
}

/// Checks GitHub Releases for newer APK versions and tracks skipped tags.
class AppUpdateService {
  AppUpdateService({this._client, this._prefs});

  static const String repoOwner = 'ngtrongha';
  static const String repoName = 'payoff_schelude';
  static const String currentVersion = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '1.1.0',
  );
  static const String _skippedTagKey = 'skipped_update_tag';

  static Uri get latestReleaseApiUri => Uri.parse(
    'https://api.github.com/repos/$repoOwner/$repoName/releases/latest',
  );

  final http.Client? _client;
  final SharedPreferences? _prefs;

  /// Compares two SemVer-like strings (`v1.2.3+4`, `1.2`, etc.).
  /// Returns `> 0` if [a] > [b], `< 0` if [a] < [b], `0` if equal.
  static int compareSemVer(String a, String b) {
    final pa = _parseSegments(a);
    final pb = _parseSegments(b);
    for (var i = 0; i < 3; i++) {
      if (pa[i] != pb[i]) return pa[i].compareTo(pb[i]);
    }
    return 0;
  }

  static List<int> _parseSegments(String raw) {
    var s = raw.trim();
    if (s.startsWith('v') || s.startsWith('V')) {
      s = s.substring(1);
    }
    s = s.split('+').first.split('-').first;
    final parts = s.split('.');
    return List<int>.generate(
      3,
      (i) => i < parts.length ? (int.tryParse(parts[i]) ?? 0) : 0,
    );
  }

  bool isTagSkipped(String tagName) =>
      _prefs?.getString(_skippedTagKey) == tagName;

  Future<void> skipTag(String tagName) async {
    await _prefs?.setString(_skippedTagKey, tagName);
  }

  Future<AppUpdateInfo?> checkForUpdate({
    String? currentVersionOverride,
  }) async {
    final ownsClient = _client == null;
    final client = _client ?? http.Client();
    try {
      final response = await client
          .get(
            latestReleaseApiUri,
            headers: const {'Accept': 'application/vnd.github+json'},
          )
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 404) {
        return null;
      }
      if (response.statusCode != 200) {
        throw Exception('Mã lỗi ${response.statusCode} từ GitHub Releases');
      }

      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final tagName = (json['tag_name'] as String? ?? '').trim();
      if (tagName.isEmpty) {
        return null;
      }

      final htmlUrlRaw = json['html_url'] as String? ??
          'https://github.com/$repoOwner/$repoName/releases/latest';
      final releasePageUrl = Uri.parse(htmlUrlRaw);

      final assets = (json['assets'] as List<dynamic>? ?? const [])
          .whereType<Map<String, dynamic>>()
          .toList();

      Uri downloadUrl = releasePageUrl;
      String? firstApkUrl;
      String? preferredApkUrl;
      for (final asset in assets) {
        final name = (asset['name'] as String? ?? '').toLowerCase();
        final url = asset['browser_download_url'] as String?;
        if (url == null || url.isEmpty || !name.endsWith('.apk')) continue;
        firstApkUrl ??= url;
        if (name.contains('sachnoxe')) {
          preferredApkUrl = url;
          break;
        }
      }
      final chosenUrl = preferredApkUrl ?? firstApkUrl;
      if (chosenUrl != null) {
        downloadUrl = Uri.parse(chosenUrl);
      }

      final rawBody = (json['body'] as String? ?? '').trim();
      final publishedRaw = json['published_at'] as String?;
      final normalizedLatest =
          tagName.startsWith('v') || tagName.startsWith('V')
              ? tagName.substring(1)
              : tagName;

      return AppUpdateInfo(
        currentVersion: currentVersionOverride ?? currentVersion,
        latestVersion: normalizedLatest,
        tagName: tagName,
        releaseNotes: rawBody,
        downloadUrl: downloadUrl,
        releasePageUrl: releasePageUrl,
        publishedAt: publishedRaw == null
            ? null
            : DateTime.tryParse(publishedRaw),
      );
    } finally {
      if (ownsClient) {
        client.close();
      }
    }
  }
}

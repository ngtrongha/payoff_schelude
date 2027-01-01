import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/app_update_service.dart';
import '../theme/app_colors.dart';
import '../theme/app_theme.dart';

/// Modal dialog notifying the user of a newer GitHub Release APK.
class AppUpdateDialog extends StatelessWidget {
  const AppUpdateDialog({
    super.key,
    required this.info,
    this.updateService,
    this.allowSkipVersion = false,
  });

  final AppUpdateInfo info;
  final AppUpdateService? updateService;
  final bool allowSkipVersion;

  static Future<void> show(
    BuildContext context, {
    required AppUpdateInfo info,
    AppUpdateService? updateService,
    bool allowSkipVersion = false,
  }) {
    return showDialog<void>(
      context: context,
      builder: (_) => AppUpdateDialog(
        info: info,
        updateService: updateService,
        allowSkipVersion: allowSkipVersion,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final notes = info.releaseNotes.isEmpty
        ? 'Phiên bản mới đã sẵn sàng với các cải tiến và sửa lỗi.'
        : info.releaseNotes;

    return AlertDialog(
      title: Row(
        children: [
          Icon(LucideIcons.download, size: 18, color: palette.accent),
          const SizedBox(width: 8),
          const Expanded(
            child: Text('Có bản cập nhật mới'),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: palette.raised,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: palette.hairline),
              ),
              child: Text(
                'v${info.currentVersion} → ${info.tagName}',
                style: AppTypography.mono(
                  context,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: palette.accent,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Ghi chú phiên bản',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 6),
            Text(
              notes,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: palette.textPrimary,
              ),
            ),
          ],
        ),
      ),
      actions: [
        if (allowSkipVersion)
          TextButton(
            onPressed: () async {
              await updateService?.skipTag(info.tagName);
              if (context.mounted) Navigator.of(context).pop();
            },
            child: const Text('Bỏ qua bản này'),
          ),
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Để sau'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: palette.accent,
            foregroundColor: palette.onAccent,
          ),
          onPressed: () async {
            final launched = await launchUrl(
              info.downloadUrl,
              mode: LaunchMode.externalApplication,
            );
            if (!context.mounted) return;
            if (!launched) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Không thể mở liên kết tải APK'),
                  backgroundColor: palette.negative,
                ),
              );
              return;
            }
            Navigator.of(context).pop();
          },
          child: const Text('Tải APK mới'),
        ),
      ],
    );
  }
}

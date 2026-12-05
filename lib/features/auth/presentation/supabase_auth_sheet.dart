import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/repositories/repository_manager.dart';
import '../../../core/theme/app_colors.dart';

/// Bottom sheet for signing in/up or signing out of the live Supabase project.
class SupabaseAuthSheet extends StatefulWidget {
  const SupabaseAuthSheet({super.key, required this.repositoryManager});

  final RepositoryManager repositoryManager;

  static Future<void> show(
    BuildContext context, {
    required RepositoryManager repositoryManager,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => SupabaseAuthSheet(repositoryManager: repositoryManager),
    );
  }

  @override
  State<SupabaseAuthSheet> createState() => _SupabaseAuthSheetState();
}

class _SupabaseAuthSheetState extends State<SupabaseAuthSheet> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isSignUp = false;
  bool _isLoading = false;
  String? _message;
  bool _isError = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submitAuth() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.length < 6) {
      setState(() {
        _isError = true;
        _message = 'Nhập email hợp lệ và mật khẩu tối thiểu 6 ký tự';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _message = null;
      _isError = false;
    });

    try {
      final auth = Supabase.instance.client.auth;
      if (_isSignUp) {
        final response = await auth.signUp(email: email, password: password);
        if (response.session != null && mounted) {
          Navigator.of(context).pop();
          return;
        }
        setState(() {
          _isError = false;
          _message = 'Đã tạo tài khoản. Vui lòng kiểm tra email để xác nhận.';
        });
      } else {
        await auth.signInWithPassword(email: email, password: password);
        if (mounted) Navigator.of(context).pop();
      }
    } on AuthException catch (e) {
      setState(() {
        _isError = true;
        _message = e.message;
      });
    } catch (e) {
      setState(() {
        _isError = true;
        _message = e.toString();
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _signOut() async {
    setState(() => _isLoading = true);
    try {
      await Supabase.instance.client.auth.signOut();
      if (mounted) Navigator.of(context).pop();
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final user = widget.repositoryManager.currentUser;
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.fromLTRB(16, 12, 16, 20 + bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 36,
              height: 4,
              decoration: BoxDecoration(
                color: palette.textMuted.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(LucideIcons.cloud, size: 18, color: palette.accent),
              const SizedBox(width: 8),
              Text(
                'Đồng bộ Supabase',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (!widget.repositoryManager.isSupabaseAvailable) ...[
            Text(
              'Ứng dụng đang chạy chế độ Dữ liệu mẫu cục bộ.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 44,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Đóng'),
              ),
            ),
          ] else if (user != null) ...[
            Text(
              'Đang đồng bộ đám mây với tài khoản:',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 6),
            Text(
              user.email ?? user.id,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: palette.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 44,
              child: OutlinedButton.icon(
                onPressed: _isLoading ? null : _signOut,
                icon: Icon(
                  LucideIcons.logOut,
                  size: 16,
                  color: palette.negative,
                ),
                label: Text(
                  'Đăng xuất về chế độ cục bộ',
                  style: TextStyle(color: palette.negative),
                ),
              ),
            ),
          ] else ...[
            Text(
              'Đăng nhập để lưu dữ liệu lên Supabase PostgreSQL (có RLS bảo mật riêng theo tài khoản).',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mật khẩu'),
            ),
            if (_message != null) ...[
              const SizedBox(height: 10),
              Text(
                _message!,
                style: TextStyle(
                  fontSize: 12,
                  color: _isError ? palette.negative : palette.positive,
                ),
              ),
            ],
            const SizedBox(height: 16),
            SizedBox(
              height: 48,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: palette.accent,
                  foregroundColor: palette.onAccent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: _isLoading ? null : _submitAuth,
                child: Text(
                  _isSignUp ? 'Tạo tài khoản & Đồng bộ' : 'Đăng nhập Supabase',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: () => setState(() {
                _isSignUp = !_isSignUp;
                _message = null;
              }),
              child: Text(
                _isSignUp
                    ? 'Đã có tài khoản? Đăng nhập'
                    : 'Chưa có tài khoản? Đăng ký mới',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

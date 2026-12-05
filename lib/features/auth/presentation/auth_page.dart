import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../core/widgets/hairline_card.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

/// Mandatory Supabase login / registration screen with zero mock data.
class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isSignUp = false;
  bool _obscurePassword = true;
  String? _localValidationError;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _submit() {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _localValidationError = 'Vui lòng nhập email hợp lệ.');
      return;
    }
    if (password.length < 6) {
      setState(
        () => _localValidationError = 'Mật khẩu phải có ít nhất 6 ký tự.',
      );
      return;
    }
    if (_isSignUp && password != _confirmPasswordController.text) {
      setState(() => _localValidationError = 'Mật khẩu xác nhận không khớp.');
      return;
    }

    setState(() => _localValidationError = null);
    final bloc = context.read<AuthBloc>();
    if (_isSignUp) {
      bloc.add(AuthEvent.signUpRequested(email: email, password: password));
    } else {
      bloc.add(AuthEvent.signInRequested(email: email, password: password));
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isDark = context.watch<ThemeCubit>().state == ThemeMode.dark;

    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        final errorText = _localValidationError ?? state.errorMessage;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: palette.background,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            actions: [
              IconButton(
                onPressed: () => context.read<ThemeCubit>().toggleTheme(),
                icon: Icon(
                  isDark ? LucideIcons.sun : LucideIcons.moon,
                  size: 18,
                  color: palette.textSecondary,
                ),
                tooltip: isDark ? 'Chuyển giao diện sáng' : 'Chuyển giao diện tối',
              ),
            ],
          ),
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 420),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: palette.hairline),
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.asset(
                              'assets/icon/app_icon.png',
                              fit: BoxFit.cover,
                              errorBuilder: (_, _, _) => Container(
                                color: palette.raised,
                                child: Icon(
                                  LucideIcons.car,
                                  size: 24,
                                  color: palette.accent,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sạch Nợ Xe',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Theo dõi dòng tiền và tính lộ trình tất toán xe',
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),
                      HairlineCard(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: palette.raised,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: palette.hairline),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _AuthTabButton(
                                      key: const Key('auth_tab_signin'),
                                      label: 'Đăng nhập',
                                      selected: !_isSignUp,
                                      onTap: () {
                                        setState(() {
                                          _isSignUp = false;
                                          _localValidationError = null;
                                        });
                                        context.read<AuthBloc>().add(
                                          const AuthEvent.clearMessages(),
                                        );
                                      },
                                    ),
                                  ),
                                  Expanded(
                                    child: _AuthTabButton(
                                      key: const Key('auth_tab_signup'),
                                      label: 'Đăng ký',
                                      selected: _isSignUp,
                                      onTap: () {
                                        setState(() {
                                          _isSignUp = true;
                                          _localValidationError = null;
                                        });
                                        context.read<AuthBloc>().add(
                                          const AuthEvent.clearMessages(),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextField(
                              key: const Key('auth_email_field'),
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              decoration: const InputDecoration(
                                labelText: 'Email',
                                hintText: 'ban@example.com',
                              ),
                            ),
                            const SizedBox(height: 12),
                            TextField(
                              key: const Key('auth_password_field'),
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: _isSignUp
                                  ? TextInputAction.next
                                  : TextInputAction.done,
                              onSubmitted: _isSignUp ? null : (_) => _submit(),
                              decoration: InputDecoration(
                                labelText: 'Mật khẩu',
                                hintText: 'Tối thiểu 6 ký tự',
                                suffixIcon: IconButton(
                                  onPressed: () => setState(
                                    () => _obscurePassword = !_obscurePassword,
                                  ),
                                  icon: Icon(
                                    _obscurePassword
                                        ? LucideIcons.eye
                                        : LucideIcons.eyeOff,
                                    size: 16,
                                    color: palette.textMuted,
                                  ),
                                ),
                              ),
                            ),
                            if (_isSignUp) ...[
                              const SizedBox(height: 12),
                              TextField(
                                key: const Key('auth_confirm_password_field'),
                                controller: _confirmPasswordController,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.done,
                                onSubmitted: (_) => _submit(),
                                decoration: const InputDecoration(
                                  labelText: 'Nhập lại mật khẩu',
                                ),
                              ),
                            ],
                            if (errorText != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: palette.negativeSurface,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  errorText,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: palette.negative,
                                  ),
                                ),
                              ),
                            ],
                            if (state.infoMessage != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: palette.positiveSurface,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  state.infoMessage!,
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: palette.positive,
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 16),
                            SizedBox(
                              height: 48,
                              child: FilledButton(
                                key: const Key('auth_submit_button'),
                                style: FilledButton.styleFrom(
                                  backgroundColor: palette.accent,
                                  foregroundColor: palette.onAccent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                onPressed: state.isSubmitting ? null : _submit,
                                child: state.isSubmitting
                                    ? SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                          color: palette.onAccent,
                                        ),
                                      )
                                    : Text(
                                        _isSignUp
                                            ? 'Tạo tài khoản'
                                            : 'Đăng nhập',
                                        style: const TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AuthTabButton extends StatelessWidget {
  const _AuthTabButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? palette.card : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: selected ? Border.all(color: palette.hairline) : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: selected ? FontWeight.w500 : FontWeight.w400,
            color: selected ? palette.textPrimary : palette.textMuted,
          ),
        ),
      ),
    );
  }
}

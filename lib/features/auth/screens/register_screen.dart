import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/auth_bloc.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/gradient_button.dart';
import '../../../core/widgets/app_snackbar.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form     = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passCtrl     = TextEditingController();
  final _confirmCtrl  = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose();
    _passCtrl.dispose(); _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthRegisterEvent(_emailCtrl.text.trim(), _passCtrl.text, _nameCtrl.text.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (ctx, state) {
        if (state is AuthAuthenticatedState) ctx.go('/home');
        if (state is AuthErrorState) AppSnackbar.error(ctx, state.message);
      },
      child: Scaffold(
        backgroundColor: AppTheme.background,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppTheme.textPrimary),
                  onPressed: () => context.go('/login'),
                ).animate().fadeIn(),

                const SizedBox(height: 16),
                Text('Create Account ✨', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w800))
                    .animate(delay: 100.ms).fadeIn().slideY(begin: 0.2, end: 0),
                const SizedBox(height: 8),
                Text('Join thousands finding their perfect PG', style: Theme.of(context).textTheme.bodyLarge)
                    .animate(delay: 150.ms).fadeIn(),

                const SizedBox(height: 32),

                Form(
                  key: _form,
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: _nameCtrl,
                        label: 'Full Name',
                        hint: 'John Doe',
                        prefixIcon: Icons.person_outline_rounded,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return 'Name is required';
                          if (v.trim().length < 2) return 'Name too short';
                          return null;
                        },
                      ).animate(delay: 200.ms).fadeIn().slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 14),

                      CustomTextField(
                        controller: _emailCtrl,
                        label: 'Email',
                        hint: 'you@example.com',
                        prefixIcon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Email is required';
                          if (!v.contains('@')) return 'Enter a valid email';
                          return null;
                        },
                      ).animate(delay: 240.ms).fadeIn().slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 14),

                      CustomTextField(
                        controller: _passCtrl,
                        label: 'Password',
                        hint: 'Min. 8 characters',
                        prefixIcon: Icons.lock_outline_rounded,
                        obscureText: _obscure,
                        suffixIcon: IconButton(
                          icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: AppTheme.textMuted, size: 20),
                          onPressed: () => setState(() => _obscure = !_obscure),
                        ),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Password is required';
                          if (v.length < 8) return 'Password must be at least 8 characters';
                          if (!v.contains(RegExp(r'[A-Z]'))) return 'Must contain an uppercase letter';
                          if (!v.contains(RegExp(r'[0-9]'))) return 'Must contain a number';
                          return null;
                        },
                      ).animate(delay: 280.ms).fadeIn().slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 14),

                      CustomTextField(
                        controller: _confirmCtrl,
                        label: 'Confirm Password',
                        hint: '••••••••',
                        prefixIcon: Icons.lock_outline_rounded,
                        obscureText: _obscure,
                        validator: (v) {
                          if (v != _passCtrl.text) return 'Passwords do not match';
                          return null;
                        },
                      ).animate(delay: 300.ms).fadeIn().slideY(begin: 0.1, end: 0),
                      const SizedBox(height: 24),

                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (ctx, state) => GradientButton(
                          onPressed: state is AuthLoadingState ? null : _submit,
                          isLoading: state is AuthLoadingState,
                          text: 'Create Account',
                        ).animate(delay: 320.ms).fadeIn().slideY(begin: 0.1, end: 0),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account? ', style: Theme.of(context).textTheme.bodyMedium),
                    GestureDetector(
                      onTap: () => context.go('/login'),
                      child: const Text('Sign In', style: TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w700, fontSize: 15)),
                    ),
                  ],
                ).animate(delay: 350.ms).fadeIn(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

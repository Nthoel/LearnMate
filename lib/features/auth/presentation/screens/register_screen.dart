import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/auth_repository.dart';
import '../widgets/form_input_box.dart';
import '../../../profile/presentation/screens/complete_profile_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _repo = const AuthRepository();
  final _formKey = GlobalKey<FormState>();
  final _fullNameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmPasswordCtrl = TextEditingController();

  bool _isSubmitting = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void dispose() {
    _fullNameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmPasswordCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    setState(() => _isSubmitting = true);

    final success = await _repo.registerUser(
      fullName: _fullNameCtrl.text,
      email: _emailCtrl.text,
      password: _passwordCtrl.text,
    );

    if (!mounted) return;
    setState(() => _isSubmitting = false);

    if (!success) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email sudah terdaftar')));
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pendaftaran berhasil, lanjut lengkapi profil'),
      ),
    );

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => CompleteProfileScreen(fullName: _fullNameCtrl.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/login_bg.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 33,
              top: 122,
              child: Container(
                width: 346.67,
                height: 674.67,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: const [
                    BoxShadow(
                      color: Color.fromRGBO(0, 0, 0, 0.25),
                      offset: Offset(0, 25),
                      blurRadius: 50,
                      spreadRadius: -12,
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(32, 32, 32, 24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Buat Akun Baru',
                          style: TextStyle(
                            fontSize: 24,
                            height: 1.33,
                            fontWeight: FontWeight.w500,
                            color: AppColors.titleBlack,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Isi informasi dasar kamu untuk memulai',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            fontWeight: FontWeight.w400,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Nama Lengkap',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            fontWeight: FontWeight.w500,
                            color: AppColors.labelColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        FormInputBox(
                          controller: _fullNameCtrl,
                          hint: 'Nama lengkap',
                          prefixIcon: Icons.person_outline_rounded,
                          validator: (value) {
                            if ((value ?? '').trim().isEmpty) {
                              return 'Nama lengkap wajib diisi';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Email',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            fontWeight: FontWeight.w500,
                            color: AppColors.labelColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        FormInputBox(
                          controller: _emailCtrl,
                          hint: 'nama@email.com',
                          prefixIcon: Icons.alternate_email_rounded,
                          keyboardType: TextInputType.emailAddress,
                          validator: (value) {
                            final v = (value ?? '').trim();
                            if (v.isEmpty) return 'Email wajib diisi';
                            if (!v.contains('@')) {
                              return 'Format email tidak valid';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            fontWeight: FontWeight.w500,
                            color: AppColors.labelColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        FormInputBox(
                          controller: _passwordCtrl,
                          hint: '********',
                          prefixIcon: Icons.lock_outline_rounded,
                          suffixIcon: _showPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          obscureText: !_showPassword,
                          onSuffixTap: () =>
                              setState(() => _showPassword = !_showPassword),
                          validator: (value) {
                            final v = value ?? '';
                            if (v.isEmpty) return 'Password wajib diisi';
                            if (v.length < 6) {
                              return 'Password minimal 6 karakter';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Konfirmasi Password',
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.43,
                            fontWeight: FontWeight.w500,
                            color: AppColors.labelColor,
                          ),
                        ),
                        const SizedBox(height: 8),
                        FormInputBox(
                          controller: _confirmPasswordCtrl,
                          hint: '********',
                          prefixIcon: Icons.lock_outline_rounded,
                          suffixIcon: _showConfirmPassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          obscureText: !_showConfirmPassword,
                          onSuffixTap: () => setState(
                            () => _showConfirmPassword = !_showConfirmPassword,
                          ),
                          validator: (value) {
                            if ((value ?? '').isEmpty) {
                              return 'Konfirmasi password wajib diisi';
                            }
                            if (value != _passwordCtrl.text) {
                              return 'Konfirmasi password tidak sama';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: 282.67,
                          height: 52,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              elevation: 4,
                              backgroundColor: AppColors.actionBlue,
                              shadowColor: const Color.fromRGBO(0, 0, 0, 0.1),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            onPressed: _isSubmitting ? null : _handleRegister,
                            child: Text(
                              _isSubmitting ? 'Memproses...' : 'Daftar',
                              style: const TextStyle(
                                fontSize: 16,
                                height: 1.5,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text(
                              'Sudah punya akun? ',
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.43,
                                fontWeight: FontWeight.w400,
                                color: AppColors.textSecondary,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: const Text(
                                'Masuk',
                                style: TextStyle(
                                  fontSize: 16,
                                  height: 1.5,
                                  fontWeight: FontWeight.w500,
                                  color: AppColors.actionBlue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

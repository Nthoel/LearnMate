import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/screens/login_screen.dart';
import '../widgets/profile_input_field.dart';
import '../widgets/profile_text_area.dart';

class CompleteProfileScreen extends StatefulWidget {
  const CompleteProfileScreen({super.key, required this.fullName});

  final String fullName;

  @override
  State<CompleteProfileScreen> createState() => _CompleteProfileScreenState();
}

class _CompleteProfileScreenState extends State<CompleteProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  final _angkatanCtrl = TextEditingController();
  final _universitasCtrl = TextEditingController();
  final _jurusanCtrl = TextEditingController();
  final _mataKuliahCtrl = TextEditingController();
  final _gayaBelajarCtrl = TextEditingController();
  final _bioCtrl = TextEditingController();

  bool _isSaving = false;

  @override
  void dispose() {
    _angkatanCtrl.dispose();
    _universitasCtrl.dispose();
    _jurusanCtrl.dispose();
    _mataKuliahCtrl.dispose();
    _gayaBelajarCtrl.dispose();
    _bioCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isSaving = true);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) {
      return;
    }
    setState(() => _isSaving = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Profil berhasil dilengkapi')));

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  String _initialFromName(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return 'L';
    }
    return trimmed.characters.first.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final initial = _initialFromName(widget.fullName);

    return Scaffold(
      body: SizedBox.expand(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/profile_bg.png',
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 23,
              top: 48,
              right: 23,
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Color(0x33FFFFFF),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 18,
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Lengkapi Profil',
                    style: TextStyle(
                      fontSize: 24,
                      height: 1.33,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 48,
              top: 141,
              right: 48,
              bottom: 24,
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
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
                      child: Form(
                        key: _formKey,
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Center(
                                child: SizedBox(
                                  width: 96,
                                  height: 96,
                                  child: Stack(
                                    children: [
                                      Container(
                                        width: 96,
                                        height: 96,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          gradient: LinearGradient(
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                            colors: [
                                              Color(0xFF5B8DEF),
                                              Color(0xFF7BA3F5),
                                            ],
                                          ),
                                        ),
                                        alignment: Alignment.center,
                                        child: Text(
                                          initial,
                                          style: const TextStyle(
                                            fontSize: 30,
                                            fontWeight: FontWeight.w400,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 0,
                                        bottom: 0,
                                        child: Container(
                                          width: 32,
                                          height: 32,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: const Color(0xFFDBEAFE),
                                              width: 1.33,
                                            ),
                                            boxShadow: const [
                                              BoxShadow(
                                                color: Color.fromRGBO(
                                                  0,
                                                  0,
                                                  0,
                                                  0.1,
                                                ),
                                                offset: Offset(0, 4),
                                                blurRadius: 6,
                                                spreadRadius: -4,
                                              ),
                                              BoxShadow(
                                                color: Color.fromRGBO(
                                                  0,
                                                  0,
                                                  0,
                                                  0.1,
                                                ),
                                                offset: Offset(0, 10),
                                                blurRadius: 15,
                                                spreadRadius: -3,
                                              ),
                                            ],
                                          ),
                                          child: const Icon(
                                            Icons.camera_alt_outlined,
                                            size: 16,
                                            color: AppColors.actionBlue,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              ProfileInputField(
                                label: 'Angkatan',
                                controller: _angkatanCtrl,
                                hintText: '2023',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Angkatan wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              ProfileInputField(
                                label: 'Universitas',
                                controller: _universitasCtrl,
                                hintText: 'Institut Teknologi Garut',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Universitas wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              ProfileInputField(
                                label: 'Jurusan',
                                controller: _jurusanCtrl,
                                hintText: 'Teknik Informatika',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Jurusan wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              ProfileInputField(
                                label: 'Mata Kuliah Favorit',
                                controller: _mataKuliahCtrl,
                                hintText: 'Kalkulus, RPL',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Mata kuliah favorit wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              ProfileInputField(
                                label: 'Gaya Belajar',
                                controller: _gayaBelajarCtrl,
                                hintText: 'Visual, Praktik',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Gaya belajar wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 16),
                              ProfileTextArea(
                                label: 'Bio',
                                controller: _bioCtrl,
                                hintText: 'Ceritakan tentang dirimu...',
                                validator: (value) {
                                  if ((value ?? '').trim().isEmpty) {
                                    return 'Bio wajib diisi';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        gradient: const LinearGradient(
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                          colors: [Color(0xFF5B8DEF), Color(0xFF7BA3F5)],
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.1),
                            offset: Offset(0, 4),
                            blurRadius: 6,
                            spreadRadius: -4,
                          ),
                          BoxShadow(
                            color: Color.fromRGBO(0, 0, 0, 0.1),
                            offset: Offset(0, 10),
                            blurRadius: 15,
                            spreadRadius: -3,
                          ),
                        ],
                      ),
                      child: ElevatedButton.icon(
                        onPressed: _isSaving ? null : _handleSave,
                        icon: const Icon(Icons.bookmark_add_outlined, size: 20),
                        label: Text(
                          _isSaving ? 'Menyimpan...' : 'Simpan',
                          style: const TextStyle(
                            fontSize: 16,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          disabledBackgroundColor: Colors.transparent,
                          disabledForegroundColor: Colors.white70,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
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
    );
  }
}

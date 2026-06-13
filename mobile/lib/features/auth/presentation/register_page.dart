import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import 'auth_controller.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});
  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? _level;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final ok = await ref.read(authControllerProvider.notifier).register(
          email: _email.text.trim(),
          password: _password.text,
          displayName: _name.text.trim(),
          level: _level,
        );
    if (ok && mounted) context.go('/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(authControllerProvider);
    return Scaffold(
      backgroundColor: AppColors.creamPaper,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.inkBlack),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('Crea tu\ncuenta.', style: AppTypography.headingLg()),
                const Gap(12),
                Text(
                  'Unos segundos y empiezas.',
                  style: AppTypography.bodyLg(color: AppColors.stoneGray),
                ),
                const Gap(32),
                TextFormField(
                  controller: _name,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                  validator: (v) => v != null && v.trim().length >= 2 ? null : 'Mínimo 2 caracteres',
                ),
                const Gap(16),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (v) => v != null && v.contains('@') ? null : 'Email inválido',
                ),
                const Gap(16),
                TextFormField(
                  controller: _password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    helperText: 'Mínimo 8 caracteres, 1 mayúscula y 1 número',
                  ),
                  validator: (v) {
                    if (v == null || v.length < 8) return 'Mínimo 8 caracteres';
                    if (!RegExp(r'^(?=.*[A-Z])(?=.*\d)').hasMatch(v)) {
                      return 'Falta 1 mayúscula y 1 número';
                    }
                    return null;
                  },
                ),
                const Gap(16),
                DropdownButtonFormField<String>(
                  initialValue: _level,
                  decoration: const InputDecoration(labelText: 'Nivel de inglés (opcional)'),
                  items: const [
                    DropdownMenuItem(value: 'A1', child: Text('A1 — Empezando')),
                    DropdownMenuItem(value: 'A2', child: Text('A2 — Básico')),
                    DropdownMenuItem(value: 'B1', child: Text('B1 — Intermedio')),
                    DropdownMenuItem(value: 'B2', child: Text('B2 — Intermedio alto')),
                    DropdownMenuItem(value: 'C1', child: Text('C1 — Avanzado')),
                    DropdownMenuItem(value: 'C2', child: Text('C2 — Dominio')),
                  ],
                  onChanged: (v) => setState(() => _level = v),
                ),
                if (state.error != null) ...[
                  const Gap(16),
                  Text(state.error!, style: AppTypography.bodySm(color: AppColors.coralPop)),
                ],
                const Gap(32),
                ElevatedButton(
                  onPressed: state.isLoading ? null : _submit,
                  child: state.isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Crear cuenta'),
                ),
                const Gap(16),
                Center(
                  child: TextButton(
                    onPressed: () => context.push('/login'),
                    child: const Text('Ya tengo cuenta'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

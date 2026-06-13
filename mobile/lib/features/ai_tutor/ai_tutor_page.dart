import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import 'ai_tutor_providers.dart';

class AiTutorPage extends ConsumerStatefulWidget {
  const AiTutorPage({super.key});
  @override
  ConsumerState<AiTutorPage> createState() => _AiTutorPageState();
}

class _AiTutorPageState extends ConsumerState<AiTutorPage> {
  final _input = TextEditingController();
  final _scroll = ScrollController();

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _input.text.trim();
    if (text.isEmpty) return;
    _input.clear();
    await ref.read(chatControllerProvider.notifier).send(text);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scroll.hasClients) {
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(chatControllerProvider);
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.freshGrass,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: const Icon(Icons.bolt, color: AppColors.inkBlack),
                ),
                const Gap(12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('SapiensaBot', style: AppTypography.subheading()),
                      Text('Tu tutor de inglés', style: AppTypography.caption()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: const EdgeInsets.all(20),
              itemCount: messages.length,
              itemBuilder: (context, i) {
                final m = messages[i];
                return _MessageBubble(message: m);
              },
            ),
          ),
          if (messages.length <= 1) _SuggestionRow(onTap: (s) {
            _input.text = s;
            _send();
          }),
          Container(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            color: AppColors.creamPaper,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _input,
                    minLines: 1,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Pregúntale algo a tu tutor…',
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const Gap(8),
                GestureDetector(
                  onTap: _send,
                  child: Container(
                    width: 52,
                    height: 52,
                    decoration: const BoxDecoration(
                      color: AppColors.inkBlack,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_upward, color: AppColors.pureWhite),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  final ChatMessage message;
  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.role == 'user';
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.8),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: isUser ? AppColors.inkBlack : AppColors.pureWhite,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Text(
          message.content,
          style: AppTypography.body(color: isUser ? AppColors.pureWhite : AppColors.inkBlack),
        ),
      ),
    );
  }
}

class _SuggestionRow extends StatelessWidget {
  final void Function(String) onTap;
  const _SuggestionRow({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      '¿Cómo se dice "estoy aprendiendo" en pasado?',
      'Explícame la diferencia entre "since" y "for"',
      'Dame un ejercicio de phrasal verbs',
    ];
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: suggestions.length,
        separatorBuilder: (_, __) => const Gap(8),
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () => onTap(suggestions[i]),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.pureWhite,
                borderRadius: BorderRadius.circular(AppSpacing.radiusButton),
                border: Border.all(color: AppColors.inkBlack, width: 1.5),
              ),
              child: Text(
                suggestions[i],
                style: AppTypography.bodySm(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          );
        },
      ),
    );
  }
}

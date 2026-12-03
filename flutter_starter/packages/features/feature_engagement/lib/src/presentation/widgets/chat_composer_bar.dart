import 'package:feature_engagement/src/domain/entities/chat.dart';
import 'package:feature_engagement/src/domain/utils/engagement_helpers.dart';
import 'package:flutter/material.dart';

class ChatComposerBar extends StatelessWidget {
  const ChatComposerBar({
    super.key,
    required this.controller,
    required this.smartReplies,
    required this.isSending,
    required this.isLoadingAi,
    required this.onSend,
    required this.onTapSmartReply,
    required this.onRequestSmartReplies,
    required this.onAdjustTone,
  });

  final TextEditingController controller;
  final List<String> smartReplies;
  final bool isSending;
  final bool isLoadingAi;
  final VoidCallback onSend;
  final ValueChanged<String> onTapSmartReply;
  final VoidCallback onRequestSmartReplies;
  final ValueChanged<AiToneMode> onAdjustTone;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (smartReplies.isNotEmpty)
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: smartReplies.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) => ActionChip(
                  label: Text(smartReplies[index]),
                  onPressed: () => onTapSmartReply(smartReplies[index]),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 8, 8),
            child: Row(
              children: [
                IconButton(
                  onPressed: isLoadingAi ? null : onRequestSmartReplies,
                  icon: const Icon(Icons.auto_awesome),
                  tooltip: 'Gợi ý trả lời AI',
                ),
                PopupMenuButton<AiToneMode>(
                  enabled: !isLoadingAi,
                  icon: const Icon(Icons.tune),
                  tooltip: 'Chỉnh văn phong AI',
                  onSelected: onAdjustTone,
                  itemBuilder: (_) => AiToneMode.values
                      .map(
                        (m) => PopupMenuItem(
                          value: m,
                          child: Text(aiToneModeLabel(m)),
                        ),
                      )
                      .toList(),
                ),
                Expanded(
                  child: TextField(
                    controller: controller,
                    minLines: 1,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Nhắn tin tới chủ không gian...',
                      isDense: true,
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                IconButton.filled(
                  onPressed: isSending ? null : onSend,
                  icon: isSending
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

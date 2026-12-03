import 'package:core/module.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_cubit.dart';
import 'package:feature_engagement/src/presentation/cubit/nexbot_state.dart';
import 'package:feature_engagement/src/presentation/widgets/nexbot_message_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NexBotPage extends StatelessWidget {
  const NexBotPage({super.key, this.workspaceId, this.currentPath});

  final int? workspaceId;
  final String? currentPath;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<NexBotCubit>()
            ..initialize(workspaceId: workspaceId, currentPath: currentPath),
      child: const _NexBotView(),
    );
  }
}

class _NexBotView extends StatefulWidget {
  const _NexBotView();

  @override
  State<_NexBotView> createState() => _NexBotViewState();
}

class _NexBotViewState extends State<_NexBotView> {
  final _inputController = TextEditingController();

  @override
  void dispose() {
    _inputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NexBotCubit, NexBotState>(
      listenWhen: (prev, curr) => prev.errorMessage != curr.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.errorMessage!)));
          context.read<NexBotCubit>().clearError();
        }
      },
      builder: (context, state) {
        final cubit = context.read<NexBotCubit>();
        return Scaffold(
          appBar: AppBar(title: const Text('Trợ lý AI NexBot')),
          body: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: state.messages.length,
                  itemBuilder: (context, index) => NexBotMessageCard(
                    entry: state.messages[index],
                    onTapSuggestion: cubit.ask,
                  ),
                ),
              ),
              if (state.isThinking) const LinearProgressIndicator(),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _inputController,
                          minLines: 1,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            hintText:
                                'Hỏi NexBot về không gian, đặt chỗ, giá...',
                            isDense: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      IconButton.filled(
                        onPressed: state.isThinking
                            ? null
                            : () {
                                final text = _inputController.text;
                                _inputController.clear();
                                cubit.ask(text);
                              },
                        icon: const Icon(Icons.send),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

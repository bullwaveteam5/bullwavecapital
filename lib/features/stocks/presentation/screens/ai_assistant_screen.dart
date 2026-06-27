import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../../core/theme/app_theme_extension.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_app_bar.dart';
import '../../../../dummy/stock_dummy_data.dart';
import '../provider/stock_features_provider.dart';

class AiAssistantScreen extends StatefulWidget {
  const AiAssistantScreen({super.key});

  @override
  State<AiAssistantScreen> createState() => _AiAssistantScreenState();
}

class _AiAssistantScreenState extends State<AiAssistantScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'AI Stock Assistant'),
      body: Column(
        children: [
          Expanded(
            child: Consumer<StockFeaturesProvider>(
              builder: (context, features, _) => ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: features.aiMessages.length,
                itemBuilder: (_, i) {
                  final m = features.aiMessages[i];
                  final isUser = m.role == 'user';
                  return Align(
                    alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
                      decoration: BoxDecoration(
                        color: isUser
                            ? AppColors.green.withValues(alpha: 0.15)
                            : context.appColors.surfaceSecondary,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(m.content),
                    ),
                  );
                },
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: StockDummyData.aiSuggestions.map((s) {
                return Padding(
                  padding: const EdgeInsets.only(right: 8, bottom: 8),
                  child: ActionChip(
                    label: Text(s, style: const TextStyle(fontSize: 12)),
                    onPressed: () => context.read<StockFeaturesProvider>().sendAiMessage(s),
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Ask about stocks...'),
                    onSubmitted: (v) {
                      if (v.trim().isEmpty) return;
                      context.read<StockFeaturesProvider>().sendAiMessage(v.trim());
                      _controller.clear();
                    },
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send_rounded, color: AppColors.green),
                  onPressed: () {
                    final v = _controller.text.trim();
                    if (v.isEmpty) return;
                    context.read<StockFeaturesProvider>().sendAiMessage(v);
                    _controller.clear();
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

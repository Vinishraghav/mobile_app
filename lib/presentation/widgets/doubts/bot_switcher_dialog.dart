import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class BotSwitcherDialog extends StatelessWidget {
  final String currentAiType;
  final Function(String, String, String, LinearGradient) onBotSelected;

  const BotSwitcherDialog({
    super.key,
    required this.currentAiType,
    required this.onBotSelected,
  });

  static const Map<String, Map<String, dynamic>> bots = {
    'chatgpt': {
      'name': 'ChatGPT',
      'description': 'General knowledge & coding',
      'gradient': LinearGradient(colors: [Color(0xFF10B981), Color(0xFF059669)]),
    },
    'perplexity': {
      'name': 'Perplexity',
      'description': 'Research & fact-checking',
      'gradient': LinearGradient(colors: [Color(0xFF9D8CFF), Color(0xFFEC4899)]),
    },
    'grok': {
      'name': 'Grok',
      'description': 'Quick answers & humor',
      'gradient': LinearGradient(colors: [Color(0xFFF59E0B), Color(0xFFEAB308)]),
    },
    'gemini': {
      'name': 'Gemini',
      'description': 'Google\'s AI assistant',
      'gradient': AppColors.primaryGradient,
    },
    'claude': {
      'name': 'Claude',
      'description': 'Detailed explanations',
      'gradient': LinearGradient(colors: [Color(0xFF14B8A6), Color(0xFF0891B2)]),
    },
  };

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Switch AI Assistant',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            ...bots.entries.map((entry) {
              final isCurrent = entry.key == currentAiType;
              return _buildBotOption(
                context,
                entry.key,
                entry.value['name'],
                entry.value['description'],
                entry.value['gradient'],
                isCurrent,
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildBotOption(
    BuildContext context,
    String aiType,
    String name,
    String description,
    LinearGradient gradient,
    bool isCurrent,
  ) {
    return InkWell(
      onTap: isCurrent
          ? null
          : () => onBotSelected(aiType, name, description, gradient),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isCurrent ? AppColors.gray100 : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isCurrent ? AppColors.primaryBlue : AppColors.gray300,
            width: isCurrent ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                gradient: gradient,
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  name[0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isCurrent
                              ? AppColors.primaryBlue
                              : Colors.black87,
                        ),
                      ),
                      if (isCurrent) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            'Current',
                            style: TextStyle(
                              fontSize: 10,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              isCurrent ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isCurrent ? AppColors.primaryBlue : AppColors.gray400,
            ),
          ],
        ),
      ),
    );
  }
}

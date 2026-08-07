import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/policy_model.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class PolicyCard extends StatelessWidget {
  final PolicyModel policy;
  final ValueChanged<String> onChanged;

  const PolicyCard({
    super.key,
    required this.policy,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController(text: policy.content);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.grey.shade200,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            policy.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 18),

          TextField(
            controller: controller,
            maxLines: 14,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: "Enter ${policy.title}",
              filled: true,
              fillColor: const Color(0xfff8f8f8),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
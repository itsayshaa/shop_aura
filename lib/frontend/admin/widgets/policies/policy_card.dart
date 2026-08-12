import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/policy_model.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class PolicyCard extends StatefulWidget {
  final PolicyModel policy;
  final ValueChanged<String> onChanged;

  const PolicyCard({
    super.key,
    required this.policy,
    required this.onChanged,
  });

  @override
  State<PolicyCard> createState() => _PolicyCardState();
}

class _PolicyCardState extends State<PolicyCard> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();

    _controller = TextEditingController(
      text: widget.policy.content,
    );
  }

  @override
  void didUpdateWidget(
    covariant PolicyCard oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    // Update the controller when a different policy
    // or new policy content is provided by the parent.
    if (oldWidget.policy.id != widget.policy.id ||
        oldWidget.policy.content != widget.policy.content) {
      final currentText = _controller.text;

      if (currentText != widget.policy.content) {
        _controller.value = TextEditingValue(
          text: widget.policy.content,
          selection: TextSelection.collapsed(
            offset: widget.policy.content.length,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleChanged(String value) {
    widget.onChanged(value);
  }

  @override
  Widget build(BuildContext context) {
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
            widget.policy.title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),

          const SizedBox(height: 18),

          TextField(
            controller: _controller,
            maxLines: 14,
            onChanged: _handleChanged,
            decoration: InputDecoration(
              hintText: 'Enter ${widget.policy.title}',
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
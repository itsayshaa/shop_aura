import 'package:flutter/material.dart';

import 'package:shop_aura/frontend/admin/models/policy_model.dart';
import 'package:shop_aura/frontend/admin/widgets/policies/policy_card.dart';
import 'package:shop_aura/frontend/admin/widgets/policies/policy_empty_state.dart';
import 'package:shop_aura/frontend/admin/widgets/policies/policy_header.dart';

class PoliciesScreen extends StatefulWidget {
  const PoliciesScreen({super.key});

  @override
  State<PoliciesScreen> createState() => _PoliciesScreenState();
}

class _PoliciesScreenState extends State<PoliciesScreen> {
  late List<PolicyModel> _policies;

  @override
  void initState() {
    super.initState();

    _policies = [
      PolicyModel(
        id: 'privacy',
        title: 'Privacy Policy',
        description: 'Manage customer privacy policy.',
        icon: '🔒',
        content:
            'Enter your Privacy Policy here...',
      ),

      PolicyModel(
        id: 'terms',
        title: 'Terms & Conditions',
        description: 'Manage terms and conditions.',
        icon: '📜',
        content:
            'Enter your Terms & Conditions here...',
      ),

      PolicyModel(
        id: 'refund',
        title: 'Refund Policy',
        description: 'Manage refund policy.',
        icon: '💰',
        content:
            'Enter your Refund Policy here...',
      ),

      PolicyModel(
        id: 'shipping',
        title: 'Shipping Policy',
        description: 'Manage shipping information.',
        icon: '🚚',
        content:
            'Enter your Shipping Policy here...',
      ),
    ];
  }

  void _updatePolicy(
    String id,
    String value,
  ) {
    final index =
        _policies.indexWhere((e) => e.id == id);

    if (index == -1) return;

    setState(() {
      _policies[index] =
          _policies[index].copyWith(
        content: value,
      );
    });
  }

  void _savePolicies() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Policies saved successfully.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            PolicyHeader(
              onSave: _savePolicies,
            ),

            const SizedBox(height: 24),

            if (_policies.isEmpty)

              PolicyEmptyState(
                onRefresh: () {
                  setState(() {});
                },
              )

            else

              LayoutBuilder(
                builder:
                    (context, constraints) {

                  if (constraints.maxWidth <
                      900) {
                    return Column(
                      children:
                          _policies.map((policy) {
                        return Padding(
                          padding:
                              const EdgeInsets.only(
                            bottom: 20,
                          ),
                          child: PolicyCard(
                            policy: policy,
                            onChanged: (value) {
                              _updatePolicy(
                                policy.id,
                                value,
                              );
                            },
                          ),
                        );
                      }).toList(),
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: _policies.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 20,
                      mainAxisSpacing: 20,
                      childAspectRatio: 1.05,
                    ),
                    itemBuilder:
                        (context, index) {

                      final policy =
                          _policies[index];

                      return PolicyCard(
                        policy: policy,
                        onChanged: (value) {
                          _updatePolicy(
                            policy.id,
                            value,
                          );
                        },
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
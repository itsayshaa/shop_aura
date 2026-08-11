import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/client/screens/policies/policyPage.dart';

/// Each of these is a thin wrapper around [PolicyPageScreen] pointed at a
/// specific policy ID. Wire these directly into your settings/menu items —
/// no list screen needed. The `policyId` MUST match the `id` you used when
/// creating the policy from the admin panel.

class TermsAndConditionsScreen extends StatelessWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "terms-and-conditions",
      fallbackTitle: "Terms & Conditions",
      fallbackIcon: Icons.description_outlined,
    );
  }
}

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "privacy-policy",
      fallbackTitle: "Privacy Policy",
      fallbackIcon: Icons.privacy_tip_outlined,
    );
  }
}

class RefundPolicyScreen extends StatelessWidget {
  const RefundPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "refund-policy",
      fallbackTitle: "Refund Policy",
      fallbackIcon: Icons.currency_exchange_outlined,
    );
  }
}

class ShippingPolicyScreen extends StatelessWidget {
  const ShippingPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "shipping-policy",
      fallbackTitle: "Shipping Policy",
      fallbackIcon: Icons.local_shipping_outlined,
    );
  }
}

class CookiePolicyScreen extends StatelessWidget {
  const CookiePolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "cookie-policy",
      fallbackTitle: "Cookie Policy",
      fallbackIcon: Icons.cookie_outlined,
    );
  }
}

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const PolicyPageScreen(
      policyId: "about-us",
      fallbackTitle: "About Us",
      fallbackIcon: Icons.info_outline_rounded,
    );
  }
}
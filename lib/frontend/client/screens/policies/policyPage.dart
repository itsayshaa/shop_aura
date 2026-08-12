import 'package:flutter/material.dart';
import 'package:shop_aura/backend/models/client/policyModel.dart';
import 'package:shop_aura/frontend/services/policyService.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

/// Fetches ONE policy by ID and renders it as a single flowing document —
/// header icon, title, "Last updated" (only if the backend provides a
/// date), then numbered sections parsed straight out of the policy's
/// `content` field. Content is fully dynamic; nothing here is hardcoded.
class PolicyPageScreen extends StatefulWidget {
  final String policyId;
  final String fallbackTitle;
  final IconData fallbackIcon;

  const PolicyPageScreen({
    super.key,
    required this.policyId,
    required this.fallbackTitle,
    this.fallbackIcon = Icons.description_outlined,
  });

  @override
  State<PolicyPageScreen> createState() => _PolicyPageScreenState();
}

class _PolicyPageScreenState extends State<PolicyPageScreen> {
  final _policyService = PolicyService();

  PolicyModel? _policy;
  bool _isLoading = true;
  bool _notFound = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadPolicy();
  }

  Future<void> _loadPolicy() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _notFound = false;
    });

    try {
      final data = await _policyService.getPolicyById(widget.policyId);

      if (!mounted) return;

      if (data == null) {
        setState(() {
          _notFound = true;
          _isLoading = false;
        });
        return;
      }

      setState(() {
        _policy = PolicyModel.fromJson(data);
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _errorMessage = "Couldn't load this page. Pull down to retry.";
        _isLoading = false;
      });
    }
  }

  /// Splits the raw content into (heading, body) blocks.
  /// A line is treated as a heading when it's short (<70 chars), doesn't
  /// end in sentence punctuation, and the next line starts a paragraph —
  /// matching content authored as "1. Heading\nBody text..." blocks.
  List<_DocBlock> _parseContent(String content) {
    final rawParagraphs = content
        .split(RegExp(r"\n\s*\n"))
        .map((p) => p.trim())
        .where((p) => p.isNotEmpty)
        .toList();

    final blocks = <_DocBlock>[];

    for (final para in rawParagraphs) {
      final lines = para.split("\n").map((l) => l.trim()).toList();

      final bool firstLineLooksLikeHeading = lines.first.length < 70 &&
          !lines.first.endsWith(".") &&
          lines.length > 1;

      if (firstLineLooksLikeHeading) {
        blocks.add(_DocBlock(
          heading: lines.first,
          body: lines.skip(1).join(" ").trim(),
        ));
      } else {
        blocks.add(_DocBlock(heading: null, body: para));
      }
    }

    return blocks;
  }

  String _formatDate(DateTime date) {
    const months = [
      "Jan", "Feb", "Mar", "Apr", "May", "Jun",
      "Jul", "Aug", "Sep", "Oct", "Nov", "Dec",
    ];
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  @override
  Widget build(BuildContext context) {
    final String title = _policy?.title.isNotEmpty == true
        ? _policy!.title
        : widget.fallbackTitle;

    final IconData icon = _policy != null
        ? PolicyIconMapper.iconFor(_policy!.icon)
        : widget.fallbackIcon;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.transparent,
        foregroundColor: AppColors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        ),
        title: Text(
          title,
          style: const TextStyle(color: AppColors.white, fontWeight: FontWeight.bold),
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            onPressed: _loadPolicy,
            icon: const Icon(Icons.refresh_rounded, color: AppColors.white),
          ),
        ],
      ),
      body: _buildBody(title, icon),
    );
  }

  Widget _buildBody(String title, IconData icon) {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (_errorMessage != null) {
      return _StatusBlock(
        icon: Icons.wifi_off_rounded,
        iconBackground: AppColors.dangerBackground,
        iconColor: AppColors.danger,
        message: _errorMessage!,
        actionLabel: "Try Again",
        onAction: _loadPolicy,
      );
    }

    if (_notFound) {
      return _StatusBlock(
        icon: Icons.search_off_rounded,
        iconBackground: AppColors.secondarySoft,
        iconColor: AppColors.primary,
        message: "This page hasn't been published yet.",
        actionLabel: "Refresh",
        onAction: _loadPolicy,
      );
    }

    final policy = _policy!;
    final blocks = _parseContent(policy.content);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.05),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: AppColors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                ),
              ],
            ),
            if (policy.updatedAt != null) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 52),
                child: Text(
                  "Last updated: ${_formatDate(policy.updatedAt!)}",
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textGrey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ),
            ],
            if (policy.description.isNotEmpty) ...[
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.only(left: 52),
                child: Text(
                  policy.description,
                  style: const TextStyle(fontSize: 12.5, color: AppColors.textGrey),
                ),
              ),
            ],
            const SizedBox(height: 22),
            const Divider(color: AppColors.cardBorder, height: 1),
            const SizedBox(height: 22),
            if (blocks.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Text(
                  "Content coming soon.",
                  style: TextStyle(color: AppColors.textGrey, fontSize: 13),
                ),
              )
            else
              for (int i = 0; i < blocks.length; i++) ...[
                if (blocks[i].heading != null) ...[
                  Text(
                    blocks[i].heading!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Text(
                  blocks[i].body,
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.65,
                    color: AppColors.textGrey,
                  ),
                ),
                if (i != blocks.length - 1) const SizedBox(height: 22),
              ],
          ],
        ),
      ),
    );
  }
}

class _DocBlock {
  final String? heading;
  final String body;

  const _DocBlock({required this.heading, required this.body});
}

class _StatusBlock extends StatelessWidget {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String message;
  final String actionLabel;
  final Future<void> Function() onAction;

  const _StatusBlock({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(color: iconBackground, shape: BoxShape.circle),
            child: Icon(icon, size: 38, color: iconColor),
          ),
          const SizedBox(height: 18),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 13.5),
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            ),
            onPressed: onAction,
            icon: const Icon(Icons.refresh_rounded, size: 18),
            label: Text(actionLabel),
          ),
        ],
      ),
    );
  }
}
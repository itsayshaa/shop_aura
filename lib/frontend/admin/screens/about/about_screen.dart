import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/admin/service/aboutService.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = true;
  bool _isSaving = false;

  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _bannerUrlController = TextEditingController();
  final TextEditingController _storyController = TextEditingController();
  final TextEditingController _missionController = TextEditingController();
  final TextEditingController _visionController = TextEditingController();

  List<Map<String, dynamic>> _teamMembers = [];

  @override
  void initState() {
    super.initState();
    _loadAboutData();
  }

  @override
  void dispose() {
    _companyNameController.dispose();
    _bannerUrlController.dispose();
    _storyController.dispose();
    _missionController.dispose();
    _visionController.dispose();
    super.dispose();
  }

  Future<void> _loadAboutData() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final about = await AboutService.instance.getAboutContent();
      _companyNameController.text = about['companyName']?.toString() ?? '';
      _bannerUrlController.text = about['bannerImageUrl']?.toString() ?? '';
      _storyController.text = about['story']?.toString() ?? '';
      _missionController.text = about['mission']?.toString() ?? '';
      _visionController.text = about['vision']?.toString() ?? '';
      
      if (about['team'] is List) {
        _teamMembers = List<Map<String, dynamic>>.from(
          (about['team'] as List).map((e) => Map<String, dynamic>.from(e)),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading About details: $e'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _saveAboutContent() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final updated = {
      'companyName': _companyNameController.text.trim(),
      'bannerImageUrl': _bannerUrlController.text.trim(),
      'story': _storyController.text.trim(),
      'mission': _missionController.text.trim(),
      'vision': _visionController.text.trim(),
      'team': _teamMembers,
    };

    try {
      await AboutService.instance.updateAboutContent(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('About page content saved successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving content: $e'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  void _addTeamMember() {
    final nameCtrl = TextEditingController();
    final roleCtrl = TextEditingController();
    final imgCtrl = TextEditingController();
    final memberFormKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Team Member', style: TextStyle(color: AppColors.primary)),
          content: Form(
            key: memberFormKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(labelText: 'Name*'),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  TextFormField(
                    controller: roleCtrl,
                    decoration: const InputDecoration(labelText: 'Role*'),
                    validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                  ),
                  TextFormField(
                    controller: imgCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Avatar Image URL',
                      helperText: 'Leave empty for default placeholder',
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (!memberFormKey.currentState!.validate()) return;
                setState(() {
                  _teamMembers.add({
                    'name': nameCtrl.text.trim(),
                    'role': roleCtrl.text.trim(),
                    'imageUrl': imgCtrl.text.trim().isEmpty 
                        ? 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&q=80&w=100'
                        : imgCtrl.text.trim(),
                  });
                });
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: AppColors.white),
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCard({required String title, required List<Widget> children, Widget? trailing}) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.cardBorder, width: 1),
      ),
      color: AppColors.white,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                if (trailing != null) trailing,
              ],
            ),
            const Divider(color: AppColors.border, height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'About Page Manager',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Edit company story, values, and team members',
                          style: TextStyle(fontSize: 14, color: AppColors.textSoft),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: _isSaving ? null : _saveAboutContent,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: AppColors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      icon: _isSaving 
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.white,
                              ),
                            )
                          : const Icon(Icons.save_rounded),
                      label: Text(_isSaving ? 'Saving...' : 'Save Content'),
                    ),
                  ],
                ),
                const SizedBox(height: 25),

                // Section 1: Overview and Branding
                _buildCard(
                  title: 'Page Details & Cover',
                  children: [
                    TextFormField(
                      controller: _companyNameController,
                      decoration: InputDecoration(
                        labelText: 'Company / Business Legal Name',
                        prefixIcon: const Icon(Icons.business_rounded, color: AppColors.accent),
                        filled: true,
                        fillColor: AppColors.secondarySoft,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _bannerUrlController,
                      decoration: InputDecoration(
                        labelText: 'Banner Cover Image URL',
                        prefixIcon: const Icon(Icons.image_outlined, color: AppColors.accent),
                        filled: true,
                        fillColor: AppColors.secondarySoft,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                  ],
                ),

                // Section 2: Copywriting (Story, Mission, Vision)
                _buildCard(
                  title: 'Brand Narratives',
                  children: [
                    TextFormField(
                      controller: _storyController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Our Story (History & Background)',
                        alignLabelWithHint: true,
                        filled: true,
                        fillColor: AppColors.secondarySoft,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _missionController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: 'Mission Statement',
                        alignLabelWithHint: true,
                        filled: true,
                        fillColor: AppColors.secondarySoft,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _visionController,
                      maxLines: 2,
                      decoration: InputDecoration(
                        labelText: 'Vision Statement',
                        alignLabelWithHint: true,
                        filled: true,
                        fillColor: AppColors.secondarySoft,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                    ),
                  ],
                ),

                // Section 3: Team Members
                _buildCard(
                  title: 'Leadership & Team',
                  trailing: TextButton.icon(
                    onPressed: _addTeamMember,
                    icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
                    label: const Text('Add Member', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                  ),
                  children: [
                    _teamMembers.isEmpty
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 20),
                            child: Center(
                              child: Text(
                                'No team members added yet.',
                                style: TextStyle(color: AppColors.textSoft, fontStyle: FontStyle.italic),
                              ),
                            ),
                          )
                        : GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _teamMembers.length,
                            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 300,
                              mainAxisExtent: 80,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                            ),
                            itemBuilder: (context, idx) {
                              final member = _teamMembers[idx];
                              return Card(
                                color: AppColors.secondarySoft,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  side: const BorderSide(color: AppColors.border),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                                  child: Row(
                                    children: [
                                      CircleAvatar(
                                        backgroundImage: NetworkImage(member['imageUrl'] ?? ''),
                                        radius: 20,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          mainAxisAlignment: MainAxisAlignment.center,
                                          children: [
                                            Text(
                                              member['name'] ?? '',
                                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.text),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            Text(
                                              member['role'] ?? '',
                                              style: const TextStyle(color: AppColors.textSoft, fontSize: 11),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            _teamMembers.removeAt(idx);
                                          });
                                        },
                                        icon: const Icon(Icons.remove_circle_outline, color: AppColors.danger, size: 20),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

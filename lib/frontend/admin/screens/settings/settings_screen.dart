import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/admin/service/settingsService.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = true;
  bool _isSaving = false;

  final TextEditingController _storeNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _currencyController = TextEditingController();
  final TextEditingController _shippingFeeController = TextEditingController();
  final TextEditingController _taxRateController = TextEditingController();
  final TextEditingController _facebookController = TextEditingController();
  final TextEditingController _instagramController = TextEditingController();
  final TextEditingController _twitterController = TextEditingController();

  bool _maintenanceMode = false;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  void dispose() {
    _storeNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _currencyController.dispose();
    _shippingFeeController.dispose();
    _taxRateController.dispose();
    _facebookController.dispose();
    _instagramController.dispose();
    _twitterController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final settings = await SettingsService.instance.getSettings();
      _storeNameController.text = settings['storeName']?.toString() ?? '';
      _emailController.text = settings['contactEmail']?.toString() ?? '';
      _phoneController.text = settings['contactPhone']?.toString() ?? '';
      _addressController.text = settings['address']?.toString() ?? '';
      _currencyController.text = settings['currency']?.toString() ?? 'USD';
      _shippingFeeController.text = settings['shippingFee']?.toString() ?? '0.0';
      _taxRateController.text = settings['taxRate']?.toString() ?? '0.0';
      _facebookController.text = settings['facebookUrl']?.toString() ?? '';
      _instagramController.text = settings['instagramUrl']?.toString() ?? '';
      _twitterController.text = settings['twitterUrl']?.toString() ?? '';
      _maintenanceMode = settings['maintenanceMode'] is bool ? settings['maintenanceMode'] as bool : false;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading settings: $e'),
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

  Future<void> _saveSettings() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    final updated = {
      'storeName': _storeNameController.text.trim(),
      'contactEmail': _emailController.text.trim(),
      'contactPhone': _phoneController.text.trim(),
      'address': _addressController.text.trim(),
      'currency': _currencyController.text.trim(),
      'shippingFee': double.tryParse(_shippingFeeController.text.trim()) ?? 0.0,
      'taxRate': double.tryParse(_taxRateController.text.trim()) ?? 0.0,
      'maintenanceMode': _maintenanceMode,
      'facebookUrl': _facebookController.text.trim(),
      'instagramUrl': _instagramController.text.trim(),
      'twitterUrl': _twitterController.text.trim(),
    };

    try {
      await SettingsService.instance.updateSettings(updated);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Settings saved successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving settings: $e'),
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

  Widget _buildCard({required String title, required List<Widget> children}) {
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
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
            const Divider(color: AppColors.border, height: 24),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool isNumber = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? const TextInputType.numberWithOptions(decimal: true) : TextInputType.text,
        validator: validator ?? (val) {
          if (val == null || val.trim().isEmpty) {
            return '$label is required';
          }
          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.accent),
          filled: true,
          fillColor: AppColors.secondarySoft,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: const BorderSide(color: AppColors.primary, width: 2),
          ),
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
                          'Store Settings',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Configure your marketplace and preferences',
                          style: TextStyle(fontSize: 14, color: AppColors.textSoft),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: _isSaving ? null : _saveSettings,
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
                      label: Text(_isSaving ? 'Saving...' : 'Save Changes'),
                    ),
                  ],
                ),
                const SizedBox(height: 25),
                
                // Section 1: Store Info
                _buildCard(
                  title: 'Store Information',
                  children: [
                    _buildTextField(
                      controller: _storeNameController,
                      label: 'Store Name',
                      icon: Icons.storefront_rounded,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _emailController,
                            label: 'Contact Email',
                            icon: Icons.email_outlined,
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) return 'Email is required';
                              if (!val.contains('@')) return 'Enter a valid email';
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: _phoneController,
                            label: 'Contact Phone',
                            icon: Icons.phone_android_rounded,
                          ),
                        ),
                      ],
                    ),
                    _buildTextField(
                      controller: _addressController,
                      label: 'Physical Address',
                      icon: Icons.location_on_outlined,
                    ),
                  ],
                ),

                // Section 2: Commerce & Currency
                _buildCard(
                  title: 'Commerce & Rates',
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller: _currencyController,
                            label: 'Currency Symbol / ISO',
                            icon: Icons.monetization_on_outlined,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: _shippingFeeController,
                            label: 'Base Shipping Fee',
                            icon: Icons.local_shipping_outlined,
                            isNumber: true,
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) return 'Required';
                              if (double.tryParse(val) == null) return 'Must be a number';
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildTextField(
                            controller: _taxRateController,
                            label: 'Tax Rate (%)',
                            icon: Icons.percent_rounded,
                            isNumber: true,
                            validator: (val) {
                              if (val == null || val.trim().isEmpty) return 'Required';
                              if (double.tryParse(val) == null) return 'Must be a number';
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                // Section 3: Maintenance & Status
                _buildCard(
                  title: 'System Settings & Status',
                  children: [
                    SwitchListTile(
                      title: const Text(
                        'Maintenance Mode',
                        style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.text),
                      ),
                      subtitle: const Text('Temporarily take the store offline for customers'),
                      activeColor: AppColors.primary,
                      activeTrackColor: AppColors.secondary,
                      value: _maintenanceMode,
                      onChanged: (bool value) {
                        setState(() {
                          _maintenanceMode = value;
                        });
                      },
                    ),
                  ],
                ),

                // Section 4: Social Media links
                _buildCard(
                  title: 'Social Media Profiles',
                  children: [
                    _buildTextField(
                      controller: _facebookController,
                      label: 'Facebook URL',
                      icon: Icons.facebook_rounded,
                      validator: (val) => null,
                    ),
                    _buildTextField(
                      controller: _instagramController,
                      label: 'Instagram URL',
                      icon: Icons.camera_alt_outlined,
                      validator: (val) => null,
                    ),
                    _buildTextField(
                      controller: _twitterController,
                      label: 'Twitter URL',
                      icon: Icons.alternate_email_rounded,
                      validator: (val) => null,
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

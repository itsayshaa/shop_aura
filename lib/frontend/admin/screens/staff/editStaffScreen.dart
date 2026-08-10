import 'package:flutter/material.dart';
import 'package:shop_aura/backend/models/client/userModel.dart';
import 'package:shop_aura/frontend/services/staffService.dart';

class EditStaffScreen extends StatefulWidget {
  final UserModel staff;

  const EditStaffScreen({
    super.key,
    required this.staff,
  });

  @override
  State<EditStaffScreen> createState() => _EditStaffScreenState();
}

class _EditStaffScreenState extends State<EditStaffScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController departmentController;
  late TextEditingController addressController;
  late TextEditingController passwordController;

  late String isActive;
  late bool isVerified;
  late bool isBlocked;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    final staff = widget.staff;

    nameController = TextEditingController(
      text: staff.name,
    );

    emailController = TextEditingController(
      text: staff.email,
    );

    phoneController = TextEditingController(
      text: staff.phone,
    );

    departmentController = TextEditingController(
      text: staff.department ?? "",
    );

    addressController = TextEditingController(
      text: staff.address.join(", "),
    );

    // Leave empty because we don't want to show
    // the existing hashed password.
    passwordController = TextEditingController();

    isActive = staff.isActive;
    isVerified = staff.isVerified;
    isBlocked = staff.isBlocked;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    departmentController.dispose();
    addressController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  Future<void> _updateStaff() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (widget.staff.id == null ||
        widget.staff.id!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Staff ID not found"),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    final error = await Staffservice.instance.updateStaff(
      id: widget.staff.id!,

      name: nameController.text.trim(),
      email: emailController.text.trim(),
      phone: phoneController.text.trim(),

      address: [
        addressController.text.trim(),
      ],

      department: departmentController.text.trim(),

      // Only send password when user enters a new one.
      password: passwordController.text.trim().isEmpty
          ? null
          : passwordController.text.trim(),

      isActive: isActive,
      isVerified: isVerified,
      isBlocked: isBlocked,
    );

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Staff updated successfully"),
      ),
    );

    Navigator.pop(context);
  }

  InputDecoration _decoration(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Staff"),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: _decoration(
                  "Name",
                  Icons.person_outline,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Name is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: _decoration(
                  "Email",
                  Icons.email_outlined,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Email is required";
                  }

                  if (!value.contains("@")) {
                    return "Enter a valid email";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: _decoration(
                  "Phone",
                  Icons.phone_outlined,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Phone is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: departmentController,
                decoration: _decoration(
                  "Department",
                  Icons.business_outlined,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Department is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: addressController,
                maxLines: 3,
                decoration: _decoration(
                  "Address",
                  Icons.location_on_outlined,
                ),
                validator: (value) {
                  if (value == null ||
                      value.trim().isEmpty) {
                    return "Address is required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: _decoration(
                  "New Password",
                  Icons.lock_outline,
                ),
              ),

              const SizedBox(height: 10),

              DropdownButtonFormField<String>(
                value: isActive,
                decoration: _decoration(
                  "Status",
                  Icons.toggle_on_outlined,
                ),
                items: const [
                  DropdownMenuItem(
                    value: "Active",
                    child: Text("Active"),
                  ),
                  DropdownMenuItem(
                    value: "Inactive",
                    child: Text("Inactive"),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      isActive = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 10),

              SwitchListTile(
                title: const Text("Verified"),
                value: isVerified,
                onChanged: (value) {
                  setState(() {
                    isVerified = value;
                  });
                },
              ),

              SwitchListTile(
                title: const Text("Blocked"),
                value: isBlocked,
                onChanged: (value) {
                  setState(() {
                    isBlocked = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : _updateStaff,
                  child: isLoading
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Text(
                          "Update Staff",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:shop_aura/backend/models/client/userModel.dart';
import 'package:shop_aura/frontend/admin/screens/staff/addStaffScreen.dart';
import 'package:shop_aura/frontend/admin/screens/staff/editStaffScreen.dart';
import 'package:shop_aura/frontend/services/staffService.dart';

class StaffListScreen extends StatefulWidget {
  const StaffListScreen({super.key});

  @override
  State<StaffListScreen> createState() => _StaffListScreenState();
}

class _StaffListScreenState extends State<StaffListScreen> {
  final staffService = Staffservice.instance;

  @override
  void initState() {
    super.initState();
    _loadStaff();
  }

  Future<void> _loadStaff() async {
    await staffService.getStaff();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _deleteStaff(UserModel staff) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Delete Staff"),
          content: Text(
            "Are you sure you want to delete ${staff.name}?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );

    if (confirm != true) return;

    if (staff.id == null || staff.id!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Staff ID not found"),
        ),
      );
      return;
    }
    print("staff id:  ${staff.id}");
    final error = await staffService.deleteStaff(
      staff.id!,
    );

    if (!mounted) return;

    if (error != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(error)),
      );
    } else {
      setState(() {});

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Staff deleted successfully"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Staff Management"),
        actions: [
          IconButton(
            onPressed: _loadStaff,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddStaffScreen(),
            ),
          );

          await _loadStaff();
        },
        child: const Icon(Icons.add),
      ),

      body: staffService.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : staffService.staffs.isEmpty
              ? const Center(
                  child: Text("No staff found"),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: staffService.staffs.length,
                  itemBuilder: (context, index) {
                    final UserModel staff =
                        staffService.staffs[index];

                    return Card(
                      margin: const EdgeInsets.only(
                        bottom: 12,
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          child: Text(
                            staff.name.isNotEmpty
                                ? staff.name[0].toUpperCase()
                                : "?",
                          ),
                        ),

                        title: Text(
                          staff.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        subtitle: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(staff.email),
                            Text(staff.phone),
                            Text(
                              staff.department ?? "No department",
                            ),
                            Text(
                              staff.isActive,
                              style: TextStyle(
                                color: staff.isActive == "Active"
                                    ? Colors.green
                                    : Colors.red,
                              ),
                            ),
                          ],
                        ),

                        trailing:
                            PopupMenuButton<String>(
                          onSelected: (value) async {
                            if (value == "edit") {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      EditStaffScreen(
                                    staff: staff,
                                  ),
                                ),
                              );

                              await _loadStaff();
                            }

                            if (value == "delete") {
                              await _deleteStaff(staff);
                            }
                          },
                          itemBuilder: (context) => const [
                            PopupMenuItem(
                              value: "edit",
                              child: Row(
                                children: [
                                  Icon(Icons.edit),
                                  SizedBox(width: 8),
                                  Text("Edit"),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: "delete",
                              child: Row(
                                children: [
                                  Icon(Icons.delete),
                                  SizedBox(width: 8),
                                  Text("Delete"),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
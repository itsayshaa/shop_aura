import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/admin/service/contactService.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';
import 'package:intl/intl.dart';

class ContactScreen extends StatefulWidget {
  const ContactScreen({super.key});

  @override
  State<ContactScreen> createState() => _ContactScreenState();
}

class _ContactScreenState extends State<ContactScreen> {
  bool _isLoading = true;
  List<Map<String, dynamic>> _inquiries = [];
  String _filterStatus = 'all'; // 'all', 'pending', 'resolved'

  @override
  void initState() {
    super.initState();
    _loadInquiries();
  }

  Future<void> _loadInquiries() async {
    setState(() {
      _isLoading = true;
    });
    try {
      final data = await ContactService.instance.getInquiries();
      setState(() {
        _inquiries = data;
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error loading contact queries: $e'),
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

  Future<void> _updateInquiry(String id, String status, String replyNotes) async {
    try {
      await ContactService.instance.updateInquiry(id, status, replyNotes);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Inquiry updated successfully!'),
            backgroundColor: AppColors.success,
          ),
        );
      }
      _loadInquiries();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error updating inquiry: $e'),
            backgroundColor: AppColors.danger,
          ),
        );
      }
    }
  }

  Future<void> _deleteInquiry(String id) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Inquiry'),
        content: const Text('Are you sure you want to permanently delete this customer message?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.danger, foregroundColor: AppColors.white),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await ContactService.instance.deleteInquiry(id);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Inquiry deleted successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
        }
        _loadInquiries();
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Error deleting inquiry: $e'),
              backgroundColor: AppColors.danger,
            ),
          );
        }
      }
    }
  }

  void _openDetailsDialog(Map<String, dynamic> inquiry) {
    final id = inquiry['id']?.toString() ?? '';
    final name = inquiry['name']?.toString() ?? '';
    final email = inquiry['email']?.toString() ?? '';
    final subject = inquiry['subject']?.toString() ?? '(No Subject)';
    final message = inquiry['message']?.toString() ?? '';
    final createdAtStr = inquiry['createdAt']?.toString() ?? '';
    
    DateTime? createdAt;
    try {
      createdAt = DateTime.parse(createdAtStr);
    } catch (_) {}

    final formattedDate = createdAt != null 
        ? DateFormat('MMM dd, yyyy - hh:mm a').format(createdAt.toLocal())
        : createdAtStr;

    final notesCtrl = TextEditingController(text: inquiry['replyNotes']?.toString() ?? '');
    String selectedStatus = inquiry['status']?.toString() ?? 'pending';

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Inquiry Details', style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
              content: SizedBox(
                width: 500,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildInfoRow('Sender', '$name ($email)'),
                      const SizedBox(height: 8),
                      _buildInfoRow('Date', formattedDate),
                      const SizedBox(height: 8),
                      _buildInfoRow('Subject', subject),
                      const Divider(height: 24, color: AppColors.border),
                      const Text(
                        'Message:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textSoft),
                      ),
                      const SizedBox(height: 6),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.secondarySoft,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Text(
                          message,
                          style: const TextStyle(fontSize: 14, color: AppColors.text, height: 1.4),
                        ),
                      ),
                      const Divider(height: 24, color: AppColors.border),
                      Row(
                        children: [
                          const Text('Status:  ', style: TextStyle(fontWeight: FontWeight.bold)),
                          DropdownButton<String>(
                            value: selectedStatus,
                            items: const [
                              DropdownMenuItem(value: 'pending', child: Text('Pending', style: TextStyle(color: AppColors.warning))),
                              DropdownMenuItem(value: 'resolved', child: Text('Resolved', style: TextStyle(color: AppColors.success))),
                            ],
                            onChanged: (val) {
                              if (val != null) {
                                setDialogState(() {
                                  selectedStatus = val;
                                });
                              }
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Admin / Reply Notes:',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.textSoft),
                      ),
                      const SizedBox(height: 6),
                      TextField(
                        controller: notesCtrl,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'Type response or follow-up notes here...',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                          fillColor: AppColors.white,
                          filled: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _updateInquiry(id, selectedStatus, notesCtrl.text.trim());
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: AppColors.white),
                  child: const Text('Update'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(fontSize: 14, color: AppColors.text),
        children: [
          TextSpan(text: '$label: ', style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSoft)),
          TextSpan(text: value),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Filter inquiries
    final filteredList = _inquiries.where((inq) {
      if (_filterStatus == 'all') return true;
      return (inq['status']?.toString() ?? 'pending') == _filterStatus;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F9),
      body: Padding(
        padding: const EdgeInsets.all(20),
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
                      'Customer Inquiries',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Manage questions and feedback sent by store visitors',
                      style: TextStyle(fontSize: 14, color: AppColors.textSoft),
                    ),
                  ],
                ),
                IconButton(
                  onPressed: _loadInquiries,
                  icon: const Icon(Icons.refresh_rounded, color: AppColors.primary),
                  tooltip: 'Refresh Inquiries',
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Filters
            Row(
              children: [
                _buildFilterChip('All Messages', 'all'),
                const SizedBox(width: 8),
                _buildFilterChip('Pending', 'pending'),
                const SizedBox(width: 8),
                _buildFilterChip('Resolved', 'resolved'),
              ],
            ),
            const SizedBox(height: 20),

            // Inquiry List
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator(color: AppColors.primary))
                  : filteredList.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.mail_outline_rounded, size: 64, color: AppColors.textSoft.withOpacity(0.5)),
                              const SizedBox(height: 16),
                              Text(
                                'No inquiries found in this category.',
                                style: TextStyle(fontSize: 16, color: AppColors.textSoft, fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: filteredList.length,
                          itemBuilder: (context, index) {
                            final inq = filteredList[index];
                            final id = inq['id']?.toString() ?? '';
                            final name = inq['name']?.toString() ?? '';
                            final email = inq['email']?.toString() ?? '';
                            final subject = inq['subject']?.toString() ?? '(No Subject)';
                            final status = inq['status']?.toString() ?? 'pending';
                            final dateStr = inq['createdAt']?.toString() ?? '';

                            DateTime? dt;
                            try {
                              dt = DateTime.parse(dateStr);
                            } catch (_) {}

                            final formattedDate = dt != null
                                ? DateFormat('MMM dd, yyyy').format(dt.toLocal())
                                : dateStr;

                            final isPending = status == 'pending';

                            return Card(
                              elevation: 0,
                              margin: const EdgeInsets.only(bottom: 12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: const BorderSide(color: AppColors.cardBorder),
                              ),
                              color: AppColors.white,
                              child: ListTile(
                                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        name,
                                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                                      ),
                                    ),
                                    Text(
                                      formattedDate,
                                      style: const TextStyle(color: AppColors.textSoft, fontSize: 12),
                                    ),
                                  ],
                                ),
                                subtitle: Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Subj: $subject',
                                          style: const TextStyle(color: AppColors.text, fontSize: 13),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: isPending ? AppColors.warningBackground : AppColors.successBackground,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(
                                          status.toUpperCase(),
                                          style: TextStyle(
                                            color: isPending ? AppColors.warning : AppColors.success,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      onPressed: () => _openDetailsDialog(inq),
                                      icon: const Icon(Icons.visibility_outlined, color: AppColors.primary),
                                      tooltip: 'View Message',
                                    ),
                                    IconButton(
                                      onPressed: () => _deleteInquiry(id),
                                      icon: const Icon(Icons.delete_outline, color: AppColors.danger),
                                      tooltip: 'Delete Inquiry',
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _filterStatus == value;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) {
        if (selected) {
          setState(() {
            _filterStatus = value;
          });
        }
      },
      selectedColor: AppColors.primary,
      textColor: isSelected ? AppColors.white : AppColors.text,
      backgroundColor: AppColors.secondarySoft,
      labelStyle: TextStyle(
        color: isSelected ? AppColors.white : AppColors.text,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: isSelected ? AppColors.primary : AppColors.border),
      ),
    );
  }
}

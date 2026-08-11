// lib/frontend/admin/screens/customers/customers_screen.dart
import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/admin/service/customerService.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  late Future<List<dynamic>> _future;
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  void initState() {
    super.initState();
    _future = CustomerService.instance.getCustomers();
  }

  Future<void> _refresh() async {
    setState(() {
      _future = CustomerService.instance.getCustomers();
    });
  }

  Future<void> _toggleBlock(Map<String, dynamic> customer) async {
    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final isCurrentlyBlocked = customer['isBlocked'] ?? false;
        return AlertDialog(
          title: Text(
            isCurrentlyBlocked ? 'Unblock Customer?' : 'Block Customer?',
          ),
          content: Text(
            isCurrentlyBlocked
                ? 'Are you sure you want to unblock ${customer['name']}?\n\nThey will be able to access their account.'
                : 'Are you sure you want to block ${customer['name']}?\n\nThey will not be able to access their account.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(
                isCurrentlyBlocked ? 'Unblock' : 'Block',
                style: TextStyle(
                  color: isCurrentlyBlocked ? Colors.blue : Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    try {
      final message = await CustomerService.instance.toggleBlock(
        customer['_id'],
        !(customer['isBlocked'] ?? false),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.green,
        ),
      );

      _refresh();
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6F6F8),
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: _refresh,
          child: FutureBuilder<List<dynamic>>(
            future: _future,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final customers = snapshot.data ?? [];
              final filtered = _query.trim().isEmpty
                  ? customers
                  : customers.where((c) {
                      final q = _query.trim().toLowerCase();
                      return c.name.toLowerCase().contains(q) ||
                          c.email.toLowerCase().contains(q) ||
                          c.phone.toLowerCase().contains(q);
                    }).toList();

              return ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'Customers',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${customers.length} registered customers',
                    style: const TextStyle(color: AppColors.textGrey),
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search customers...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (filtered.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 60),
                      child: Center(child: Text('No customers found')),
                    )
                  else
                    ...filtered.map((customer) {
                      final isBlocked = customer['isBlocked'] ?? false;
                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: AppColors.primary.withOpacity(
                                .1,
                              ),
                              child: Text(
                                customer['name'].isNotEmpty
                                    ? customer['name'][0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    customer['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    customer['email'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textGrey,
                                    ),
                                  ),
                                  Text(
                                    customer['phone'],
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isBlocked
                                        ? Colors.red.shade50
                                        : Colors.green.shade50,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    isBlocked ? 'Blocked' : 'Active',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color:
                                          isBlocked ? Colors.red : Colors.green,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                // ===== OPTION 1: Icon Button =====
                                IconButton(
                                  onPressed: () => _toggleBlock(customer),
                                  icon: Icon(
                                    isBlocked
                                        ? Icons.lock_open_rounded
                                        : Icons.lock_rounded,
                                  ),
                                  color: isBlocked ? Colors.blue : Colors.red,
                                  tooltip: isBlocked ? 'Unblock' : 'Block',
                                  iconSize: 20,
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
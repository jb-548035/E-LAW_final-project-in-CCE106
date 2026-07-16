import 'package:flutter/material.dart';
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/app_colors.dart';
import '../../models/inquiry_model.dart';

class StaffInquiriesScreen extends StatefulWidget {
  const StaffInquiriesScreen({super.key});

  @override
  State<StaffInquiriesScreen> createState() => _StaffInquiriesScreenState();
}

class _StaffInquiriesScreenState extends State<StaffInquiriesScreen> {
  String _selectedStatus = 'all';
  List<InquiryModel> _inquiries = [];
  List<InquiryModel> _filteredInquiries = [];
  bool _isLoading = true;

  // ✅ Real-time listener subscription
  StreamSubscription<QuerySnapshot>? _inquirySubscription;

  @override
  void initState() {
    super.initState();
    _listenToInquiries();
  }

  @override
  void dispose() {
    // ✅ Cancel subscription when screen is disposed
    _inquirySubscription?.cancel();
    super.dispose();
  }

  // ✅ Real-time listener for inquiries
  void _listenToInquiries() {
    _inquirySubscription = FirebaseFirestore.instance
        .collection('inquiries')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .listen(
          (snapshot) {
            setState(() {
              _isLoading = false;
              _inquiries = snapshot.docs
                  .map((doc) => InquiryModel.fromJson(doc.data()))
                  .toList();
              _filterInquiries();
            });
          },
          onError: (error) {
            setState(() => _isLoading = false);
            print('❌ Error listening to inquiries: $error');
          },
        );
  }

  void _filterInquiries() {
    setState(() {
      if (_selectedStatus == 'all') {
        _filteredInquiries = List.from(_inquiries);
      } else {
        _filteredInquiries = _inquiries
            .where((i) => i.status == _selectedStatus)
            .toList();
      }
    });
  }

  Future<void> _loadInquiries() async {
    // This is now handled by the real-time listener
    // Just refresh the listener
    _inquirySubscription?.cancel();
    _listenToInquiries();
  }

  Future<void> _respondToInquiry(InquiryModel inquiry) async {
    final responseController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Respond to: ${inquiry.subject}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'From: ${inquiry.userName} (${inquiry.userEmail})',
              style: const TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primaryLight.withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                inquiry.message,
                style: const TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: responseController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Response',
                hintText: 'Type your response here...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (responseController.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter a response'),
                    backgroundColor: AppColors.error,
                  ),
                );
                return;
              }
              Navigator.pop(context, true);
            },
            child: const Text('Send Response'),
          ),
        ],
      ),
    );

    if (result == true && responseController.text.isNotEmpty) {
      try {
        await FirebaseFirestore.instance
            .collection('inquiries')
            .doc(inquiry.id)
            .update({
              'staffResponse': responseController.text.trim(),
              'status': 'resolved',
              'resolvedAt': FieldValue.serverTimestamp(),
              'updatedAt': FieldValue.serverTimestamp(),
            });

        // ✅ Show success notification
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✅ Response sent and inquiry resolved!'),
              backgroundColor: AppColors.success,
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('❌ Failed to send response: $e'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }

  String _getStatusLabel(String status) {
    switch (status) {
      case 'pending':
        return 'Pending';
      case 'in_progress':
        return 'In Progress';
      case 'resolved':
        return 'Resolved';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return AppColors.warning;
      case 'in_progress':
        return Colors.blue;
      case 'resolved':
        return AppColors.success;
      default:
        return AppColors.textLight;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Customer Inquiries'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadInquiries,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                // Status Filter
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      _buildFilterChip('All', 'all'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Pending', 'pending'),
                      const SizedBox(width: 8),
                      _buildFilterChip('In Progress', 'in_progress'),
                      const SizedBox(width: 8),
                      _buildFilterChip('Resolved', 'resolved'),
                    ],
                  ),
                ),
                // Count badge
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total: ${_inquiries.length} inquiries',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          'Showing ${_filteredInquiries.length}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                // List
                Expanded(
                  child: _filteredInquiries.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.inbox_outlined,
                                size: 64,
                                color: Colors.grey,
                              ),
                              SizedBox(height: 16),
                              Text(
                                'No inquiries',
                                style: TextStyle(color: Colors.grey),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Customers can submit inquiries from the app',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: _filteredInquiries.length,
                          itemBuilder: (context, index) {
                            final inquiry = _filteredInquiries[index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                title: Text(
                                  inquiry.subject,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      inquiry.message,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                    const SizedBox(height: 4),
                                    Row(
                                      children: [
                                        Text(
                                          'From: ${inquiry.userName} • ${_formatDate(inquiry.createdAt)}',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppColors.textSecondary,
                                          ),
                                        ),
                                      ],
                                    ),
                                    if (inquiry.staffResponse != null) ...[
                                      const SizedBox(height: 4),
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: AppColors.success.withOpacity(
                                            0.1,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.check_circle,
                                              size: 14,
                                              color: AppColors.success,
                                            ),
                                            const SizedBox(width: 4),
                                            Expanded(
                                              child: Text(
                                                'Responded: ${inquiry.staffResponse}',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 11,
                                                  color: AppColors.success,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                                trailing: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: _getStatusColor(
                                          inquiry.status,
                                        ).withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        _getStatusLabel(inquiry.status),
                                        style: TextStyle(
                                          color: _getStatusColor(
                                            inquiry.status,
                                          ),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    if (inquiry.status != 'resolved')
                                      IconButton(
                                        icon: const Icon(
                                          Icons.reply_outlined,
                                          color: AppColors.primaryBrown,
                                          size: 20,
                                        ),
                                        onPressed: () =>
                                            _respondToInquiry(inquiry),
                                      ),
                                  ],
                                ),
                                onTap: () {
                                  if (inquiry.status != 'resolved') {
                                    _respondToInquiry(inquiry);
                                  }
                                },
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final isSelected = _selectedStatus == value;
    return Expanded(
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {
          setState(() {
            _selectedStatus = value;
            _filterInquiries();
          });
        },
        backgroundColor: AppColors.primaryWhite,
        selectedColor: AppColors.primaryBrown,
        labelStyle: TextStyle(
          color: isSelected ? AppColors.primaryWhite : AppColors.textPrimary,
          fontSize: 11,
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

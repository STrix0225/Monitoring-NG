import 'package:flutter/material.dart';
import 'package:monitoring_2/utils/colors.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  final List<Map<String, dynamic>> _users = [
    {
      'id': '001',
      'name': 'John Doe',
      'email': 'john@example.com',
      'plan': 'Premium',
      'status': 'Active',
      'dataUsed': '250 GB',
      'joinDate': '2024-01-15',
    },
    {
      'id': '002',
      'name': 'Sarah Smith',
      'email': 'sarah@example.com',
      'plan': 'Business',
      'status': 'Active',
      'dataUsed': '1.2 TB',
      'joinDate': '2024-01-10',
    },
    {
      'id': '003',
      'name': 'Mike Johnson',
      'email': 'mike@example.com',
      'plan': 'Basic',
      'status': 'Inactive',
      'dataUsed': '50 GB',
      'joinDate': '2024-01-05',
    },
    {
      'id': '004',
      'name': 'Emma Wilson',
      'email': 'emma@example.com',
      'plan': 'Premium',
      'status': 'Active',
      'dataUsed': '750 GB',
      'joinDate': '2023-12-20',
    },
    {
      'id': '005',
      'name': 'David Brown',
      'email': 'david@example.com',
      'plan': 'Business',
      'status': 'Suspended',
      'dataUsed': '2.1 TB',
      'joinDate': '2023-12-15',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: SafeArea(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'User Management',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add, color: Colors.white),
                        onPressed: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${_users.length} total users',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Search and Filter
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search users...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: AppColors.border),
                      ),
                      filled: true,
                      fillColor: AppColors.cardBackground,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.cardBackground,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Icon(Icons.filter_list, color: AppColors.primary),
                ),
              ],
            ),
          ),

          // Users List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _users.length,
              itemBuilder: (context, index) {
                final user = _users[index];
                return _buildUserCard(user);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserCard(Map<String, dynamic> user) {
    Color statusColor = AppColors.success;
    if (user['status'] == 'Inactive') {
      statusColor = AppColors.textSecondary;
    } else if (user['status'] == 'Suspended') {
      statusColor = AppColors.error;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                Icons.person,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        user['name'],
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          user['status'],
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user['email'],
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          user['plan'],
                          style: TextStyle(
                            color: AppColors.primary,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.data_usage, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(
                        user['dataUsed'],
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            IconButton(
              icon: Icon(Icons.more_vert, color: AppColors.textSecondary),
              onPressed: () {
                _showUserOptions(user);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showUserOptions(Map<String, dynamic> user) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  user['name'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.edit, color: AppColors.primary),
                title: const Text('Edit User'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.cloud, color: AppColors.primary),
                title: const Text('View Data Usage'),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.receipt, color: AppColors.primary),
                title: const Text('View Billing'),
                onTap: () {},
              ),
              if (user['status'] == 'Active')
                ListTile(
                  leading: Icon(Icons.pause, color: AppColors.warning),
                  title: const Text('Suspend Account'),
                  onTap: () {},
                ),
              if (user['status'] == 'Suspended')
                ListTile(
                  leading: Icon(Icons.play_arrow, color: AppColors.success),
                  title: const Text('Activate Account'),
                  onTap: () {},
                ),
              ListTile(
                leading: Icon(Icons.delete, color: AppColors.error),
                title: const Text('Delete Account'),
                onTap: () {},
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}
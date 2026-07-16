import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import '../customer/home_screen.dart';
import '../staff/staff_order_management_screen.dart';
import 'admin_dashboard_screen.dart';

class AdminPinScreen extends StatefulWidget {
  const AdminPinScreen({super.key});

  @override
  State<AdminPinScreen> createState() => _AdminPinScreenState();
}

class _AdminPinScreenState extends State<AdminPinScreen> {
  final TextEditingController _pinController = TextEditingController();
  static const String _correctPin = '1234';
  bool _isError = false;
  int _failedAttempts = 0;

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _verifyPin() {
    final authProvider = context.read<AuthProvider>();

    if (_pinController.text == _correctPin) {
      _failedAttempts = 0;

      if (authProvider.isAdmin) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
        );
      } else if (authProvider.isStaff) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const StaffOrderManagementScreen()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomeScreen()),
        );
      }
    } else {
      _failedAttempts++;
      setState(() {
        _isError = true;
        _pinController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;
    final roleLabel = authProvider.isAdmin ? 'Admin' : 'Staff';

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          // ✅ Wrap with SingleChildScrollView
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Icon - Smaller
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.primaryBrown,
                  borderRadius: BorderRadius.circular(24),
                  gradient: AppColors.primaryGradient,
                ),
                child: Icon(
                  authProvider.isAdmin
                      ? Icons.admin_panel_settings
                      : Icons.badge_outlined,
                  size: 40,
                  color: AppColors.primaryWhite,
                ),
              ),
              const SizedBox(height: 20),

              // Title - Smaller
              Text(
                '$roleLabel Access',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),

              Text(
                'Enter your PIN to continue',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (user != null) ...[
                const SizedBox(height: 4),
                Text(user.email, style: Theme.of(context).textTheme.bodySmall),
              ],
              const SizedBox(height: 24),

              // PIN Input - Smaller
              TextField(
                controller: _pinController,
                obscureText: true,
                maxLength: 4,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, letterSpacing: 12),
                decoration: InputDecoration(
                  counterText: '',
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide(
                      color: _isError
                          ? AppColors.error
                          : AppColors.primaryLight,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppColors.primaryBrown,
                      width: 2,
                    ),
                  ),
                  errorText: _isError ? AppStrings.pinIncorrect : null,
                  errorStyle: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                onChanged: (value) {
                  if (_isError) {
                    setState(() => _isError = false);
                  }
                  if (value.length == 4) {
                    _verifyPin();
                  }
                },
              ),
              const SizedBox(height: 24),

              // Number Pad - Smaller with reduced spacing
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.2,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  _buildNumberButton('1'),
                  _buildNumberButton('2'),
                  _buildNumberButton('3'),
                  _buildNumberButton('4'),
                  _buildNumberButton('5'),
                  _buildNumberButton('6'),
                  _buildNumberButton('7'),
                  _buildNumberButton('8'),
                  _buildNumberButton('9'),
                  const SizedBox.shrink(),
                  _buildNumberButton('0'),
                  _buildDeleteButton(),
                ],
              ),
              const SizedBox(height: 12),

              // Logout - Smaller
              TextButton.icon(
                onPressed: () async {
                  await authProvider.logout();
                  if (mounted) {
                    Navigator.pop(context);
                  }
                },
                icon: const Icon(Icons.logout, size: 18),
                label: const Text(AppStrings.logout),
                style: TextButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberButton(String number) {
    return InkWell(
      onTap: () {
        if (_pinController.text.length < 4) {
          setState(() {
            _pinController.text += number;
            _isError = false;
          });
          if (_pinController.text.length == 4) {
            _verifyPin();
          }
        }
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primaryLight),
        ),
        child: Center(
          child: Text(
            number,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton() {
    return InkWell(
      onTap: () {
        if (_pinController.text.isNotEmpty) {
          setState(() {
            _pinController.text = _pinController.text.substring(
              0,
              _pinController.text.length - 1,
            );
            _isError = false;
          });
        }
      },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.primaryWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primaryLight),
        ),
        child: const Center(
          child: Icon(
            Icons.backspace_outlined,
            size: 24,
            color: AppColors.error,
          ),
        ),
      ),
    );
  }
}

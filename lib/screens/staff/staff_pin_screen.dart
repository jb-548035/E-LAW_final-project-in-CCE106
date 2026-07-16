import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../providers/auth_provider.dart';
import 'staff_dashboard_screen.dart';

class StaffPinScreen extends StatefulWidget {
  const StaffPinScreen({super.key});

  @override
  State<StaffPinScreen> createState() => _StaffPinScreenState();
}

class _StaffPinScreenState extends State<StaffPinScreen> {
  final TextEditingController _pinController = TextEditingController();
  final String _correctPin = '4321';
  bool _isError = false;
  int _attempts = 0;
  bool _isLocked = false;

  void _verifyPin() {
    if (_isLocked) return;

    if (_pinController.text == _correctPin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const StaffDashboardScreen()),
      );
    } else {
      setState(() {
        _isError = true;
        _attempts++;
        _pinController.clear();

        if (_attempts >= 3) {
          _isLocked = true;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Too many failed attempts. Please contact admin.'),
              backgroundColor: AppColors.error,
              duration: Duration(seconds: 3),
            ),
          );

          Future.delayed(const Duration(seconds: 30), () {
            if (mounted) {
              setState(() {
                _isLocked = false;
                _attempts = 0;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('PIN entry unlocked. Try again.'),
                  backgroundColor: AppColors.success,
                ),
              );
            }
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final user = authProvider.user;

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
                child: const Icon(
                  Icons.work_outline,
                  size: 40,
                  color: AppColors.primaryWhite,
                ),
              ),
              const SizedBox(height: 20),

              // Title - Smaller
              Text(
                'Staff Access',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 4),

              Text(
                'Enter your staff PIN to continue',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              if (user != null) ...[
                const SizedBox(height: 4),
                Text(user.email, style: Theme.of(context).textTheme.bodySmall),
              ],
              if (_isLocked) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.error.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.error),
                  ),
                  child: const Text(
                    '🔒 Too many attempts. Please wait 30 seconds.',
                    style: TextStyle(
                      color: AppColors.error,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),

              // PIN Input - Smaller
              TextField(
                controller: _pinController,
                obscureText: true,
                maxLength: 4,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                enabled: !_isLocked,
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

              // Number Pad - Smaller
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

              // Logout Button - Smaller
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

              // PIN Hint - Smaller
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Default PIN: 4321',
                  style: TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberButton(String number) {
    return InkWell(
      onTap: _isLocked
          ? null
          : () {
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
          color: _isLocked
              ? AppColors.primaryLight.withOpacity(0.3)
              : AppColors.primaryWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _isLocked
                ? AppColors.primaryLight.withOpacity(0.3)
                : AppColors.primaryLight,
          ),
        ),
        child: Center(
          child: Text(
            number,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: _isLocked ? AppColors.textLight : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDeleteButton() {
    return InkWell(
      onTap: _isLocked
          ? null
          : () {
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
          color: _isLocked
              ? AppColors.primaryLight.withOpacity(0.3)
              : AppColors.primaryWhite,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: _isLocked
                ? AppColors.primaryLight.withOpacity(0.3)
                : AppColors.primaryLight,
          ),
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

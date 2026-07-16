import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SuccessAnimation extends StatelessWidget {
  final String message;
  final VoidCallback? onComplete;

  const SuccessAnimation({super.key, required this.message, this.onComplete});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/animations/success.json',
            width: 200,
            height: 200,
            repeat: false,
            onLoaded: (composition) {
              // Auto navigate after animation completes
              Future.delayed(const Duration(seconds: 2), () {
                if (onComplete != null) onComplete!();
              });
            },
          ),
          const SizedBox(height: 16),
          Text(
            message,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

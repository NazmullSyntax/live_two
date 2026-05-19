import 'package:flutter/material.dart';

class PaymentSuccessDialog extends StatelessWidget {
  const PaymentSuccessDialog({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Payment Successful!'),
      content: const Column(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.check_circle, size: 60, color: Colors.green),
        SizedBox(height: 16),
        Text('Your payment has been processed successfully.'),
        SizedBox(height: 8),
        Text('Booking confirmation sent to your email.', textAlign: TextAlign.center),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
    );
  }
}

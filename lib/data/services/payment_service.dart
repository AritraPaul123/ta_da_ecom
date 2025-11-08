import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter/material.dart';

class PaymentService {
  late Razorpay _razorpay;

  PaymentService() {
    _razorpay = Razorpay();
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {}

  void _handlePaymentError(PaymentFailureResponse response) {}

  void _handleExternalWallet(ExternalWalletResponse response) {}

  void openCheckout(
    double amount,
    String name,
    String email,
    String contact,
    Function(PaymentSuccessResponse) onSuccess,
    Function(PaymentFailureResponse) onError,
  ) {
    var options = {
      'key': 'rzp_test_RJNRcbHSZlvbrO',
      'amount': (amount * 100).toInt(),
      'name': name,
      'description': 'E-commerce Payment',
      'prefill': {'contact': contact, 'email': email},
      'external': {
        'wallets': ['paytm'],
      },
    };

    try {
      _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (response) {
        onSuccess(response as PaymentSuccessResponse);
      });
      _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (response) {
        onError(response as PaymentFailureResponse);
      });

      _razorpay.open(options);
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  void dispose() {
    _razorpay.clear();
  }
}

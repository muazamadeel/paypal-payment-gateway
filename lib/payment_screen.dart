import 'package:flutter/material.dart';
import 'package:payment_gateway_paypal/paypal_service.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaymentScreen extends StatefulWidget {
  final Function(String?) onFinish;

  const PaymentScreen({super.key, required this.onFinish});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String? checkoutUrl;
  String? executeUrl;
  String? accessToken;

  final PaypalServices services = PaypalServices();

  final String returnURL = "https://return.example.com";
  final String cancelURL = "https://cancel.example.com";

  WebViewController? controller;

  @override
  void initState() {
    super.initState();
    loadPayment();
  }

  Future<void> loadPayment() async {
    try {
      accessToken = await services.getAccessToken();

      if (accessToken == null) {
        debugPrint("❌ Access token is null");
        return;
      }

      final transactions = getOrderParams();

      final res = await services.createPayment(transactions, accessToken!);

      if (res == null) {
        debugPrint("❌ Payment creation failed");
        return;
      }

      checkoutUrl = res["approvalUrl"];
      executeUrl = res["executeUrl"];

      if (checkoutUrl == null || executeUrl == null) {
        debugPrint("❌ URLs missing in response");
        return;
      }

      controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setNavigationDelegate(
          NavigationDelegate(
            onNavigationRequest: (request) {
              final url = request.url;

              if (url.contains(returnURL)) {
                final uri = Uri.parse(url);
                final payerId = uri.queryParameters["PayerID"];

                if (payerId != null &&
                    executeUrl != null &&
                    accessToken != null) {
                  services
                      .executePayment(executeUrl!, payerId, accessToken!)
                      .then((id) {
                        widget.onFinish(id);
                        Navigator.pop(context);
                      });
                } else {
                  Navigator.pop(context);
                }

                return NavigationDecision.prevent;
              }

              if (url.contains(cancelURL)) {
                Navigator.pop(context);
                return NavigationDecision.prevent;
              }

              return NavigationDecision.navigate;
            },
          ),
        )
        ..loadRequest(Uri.parse(checkoutUrl!));

      setState(() {});
    } catch (e, stackTrace) {
      debugPrint("❌ Error in loadPayment: $e");
      debugPrint("$stackTrace");
    }
  }

  Map<String, dynamic> getOrderParams() {
    return {
      "intent": "sale",
      "payer": {"payment_method": "paypal"},
      "transactions": [
        {
          "amount": {
            "total": "10",
            "currency": "USD",
            "details": {
              "subtotal": "10",
              "shipping": "0",
              "shipping_discount": "0",
            },
          },
          "description": "Test Payment",
        },
      ],
      "redirect_urls": {"return_url": returnURL, "cancel_url": cancelURL},
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PayPal Payment")),
      body: controller == null
          ? const Center(child: CircularProgressIndicator())
          : WebViewWidget(controller: controller!),
    );
  }
}

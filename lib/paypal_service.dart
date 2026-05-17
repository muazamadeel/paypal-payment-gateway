import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:http_auth/http_auth.dart';

class PaypalServices {
  String domain = "https://api.sandbox.paypal.com";

  String clientId = "YOUR_CLIENT_ID";
  String secret = "YOUR_SECRET";

  Future<String?> getAccessToken() async {
    try {
      var client = BasicAuthClient(clientId, secret);
      var response = await client.post(
        Uri.parse('$domain/v1/oauth2/token'),
        headers: {"content-type": "application/x-www-form-urlencoded"},
        body: {"grant_type": "client_credentials"},
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body["access_token"];
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<Map<String, String>?> createPayment(
    Map<String, dynamic> transactions,
    String accessToken,
  ) async {
    try {
      var response = await http.post(
        Uri.parse("$domain/v1/payments/payment"),
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
        body: jsonEncode(transactions),
      );

      final body = jsonDecode(response.body);

      if (response.statusCode == 201) {
        List links = body["links"];

        String approvalUrl = "";
        String executeUrl = "";

        for (var link in links) {
          if (link["rel"] == "approval_url") {
            approvalUrl = link["href"];
          }
          if (link["rel"] == "execute") {
            executeUrl = link["href"];
          }
        }

        return {"approvalUrl": approvalUrl, "executeUrl": executeUrl};
      }
    } catch (e) {
      print(e);
    }
    return null;
  }

  Future<String?> executePayment(
    String url,
    String payerId,
    String accessToken,
  ) async {
    try {
      var response = await http.post(
        Uri.parse(url),
        headers: {
          "content-type": "application/json",
          "Authorization": "Bearer $accessToken",
        },
        body: jsonEncode({"payer_id": payerId}),
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        return body["id"];
      }
    } catch (e) {
      print(e);
    }
    return null;
  }
}

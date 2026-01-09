import 'dart:convert';
import 'dart:io';
import 'package:ecommerce_app_withbackends/constant/global.dart';
import 'package:ecommerce_app_withbackends/data/exception/app_exception.dart';
import 'package:ecommerce_app_withbackends/data/network/base_api.services.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class NetworkApiServices extends BaseApiServices {
  NetworkApiServices._internal();
  static final NetworkApiServices _instance = NetworkApiServices._internal();
  factory NetworkApiServices() => _instance;

  // final Map<String, String> header = {
  //   'Content-Type': 'application/json',
  //   'secretkey': Globals.SECRET_KEY
  // };

  Map<String, String> buildHeaders({String? accessToken}) {
    final headers = {
      'Content-Type': 'application/json',
      'secretkey': Globals.SECRET_KEY,
    };

    if (accessToken != null && accessToken.isNotEmpty) {
      headers['Authorization'] = accessToken;
    }

    return headers;
  }

  @override
  Future postApi(String url, Map<String, dynamic> body, {String? token}) async {
    dynamic jsonResponse;
    try {
      final response = await http.post(Uri.parse(url),
          headers: buildHeaders(accessToken: token), body: jsonEncode(body));
      if (kDebugMode) {
        print("Response Body: ${response.body}");
      }

      jsonResponse = returnresponse(response);
    } on SocketException {
      throw NetworkException();
    } catch (e) {
      if (kDebugMode) {
        print(e.toString());
      }
    }
    return jsonResponse;
  }

  dynamic returnresponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
        return jsonDecode(response.body);

      case 400:
        return BadException();
      case 401:
        return UnauthorizedException();

      default:
        throw Exception(
            "Unexpected error: ${response.statusCode} → ${response.body}");
    }
  }
}

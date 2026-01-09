abstract class BaseApiServices {
  Future<dynamic> postApi(String url, Map<String, dynamic> body,
      {String? token});
}

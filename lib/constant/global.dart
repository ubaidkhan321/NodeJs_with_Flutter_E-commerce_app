// ignore_for_file: non_constant_identifier_names

import 'package:flutter_dotenv/flutter_dotenv.dart';

class Globals {
  static String Base_Url = dotenv.env['BASE_URL'] ?? '';
  static String SECRET_KEY = dotenv.env['SECRET_KEY'] ?? '';
  static String SIGNUP = '$Base_Url/register';
  static String SIGNIN = '$Base_Url/login';
  static String ADDPRODUCT = '$Base_Url/admin/addproduct';
  static String GETPRODUCT = '$Base_Url/admin/getproducts';
}

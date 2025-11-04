import 'package:dio/dio.dart';
final String baseUrl = 'http://192.168.1.95:5000';
int? loginid;
class Apilogin {
  final Dio dio = Dio();

  
  Future<bool> loginUser({
    required String Email,
    required String password,
  }) async {
    try {
      final response = await dio.post(
       '$baseUrl/Login/',
        data: {
          'username': Email,
          'password': password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        loginid=response.data['login_id'];
        print('login successful: ${response.data}');
        return true;
      } else {
        print(' Server error: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print(' Error login user: $e');
      return false;
    }
  }
}

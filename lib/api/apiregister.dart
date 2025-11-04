
import 'package:dio/dio.dart';
import 'package:eyes/api/loginapi.dart';
import 'package:flutter/material.dart';
import 'package:eyes/ulogin.dart';

class ApiRegister {
  final Dio dio = Dio();


 

  Future<bool> registerUser(
    BuildContext context, {
    required String Email,
    required String Name,
    required String Password,
   
    required String Age,
    required String Place,
    required String Mobile, required String gender, required String Username,
  }) async {
    try {
      final response = await dio.post(
        '$baseUrl/registration/', 
        data: {
          'Name': Name,
          'Email': Email,
          'username': Email,
          'password': Password,
          'Age':Age,
       'Gender':gender,
         'Place':Place,
          "Mobile":Mobile,
          
        },
        
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration Successful! Please log in.'),
            backgroundColor: Colors.green,
          ),
        );

        // Navigate to login page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const login()),
        );

        print('Registration successful: ${response.data}');
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Server Error: ${response.statusCode}'),
            backgroundColor: Colors.redAccent,
          ),
        );
        print(' Server error: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      print('Error registering user: $e');
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     content: Text('Error connecting to the server. Try again later.'),
      //     backgroundColor: Colors.redAccent,
      //   ),
      // );
      return false;
    }
  }
}

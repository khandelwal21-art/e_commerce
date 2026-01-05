import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CreateNewPasswordService extends GetxService{
  Future<Map<String,dynamic>> createNewPassword(
      String newPassword,String password) async {
    try {
      final response = await http.post(
        Uri.parse(
            "http://192.168.1.24:5000/api/v1/auth/reset"),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json"
        },
        body: jsonEncode({
          "newPassword": newPassword,
          "password": password
        }
        ),
      );
      final Map<String, dynamic> result = jsonDecode(response.body);
      if (response.statusCode == 200 ||
          response.statusCode == 201 && result['status'] == true) {
        return {"success": true, "data": result};
      } else {
        return {"success": false, "message": result["message"]};
      }
    }
    catch(e){
      return {"success":false,"message":"Error: $e"};
  }

  }

}
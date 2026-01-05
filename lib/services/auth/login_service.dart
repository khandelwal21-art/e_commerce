import 'dart:convert';
import 'dart:math';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginService extends GetxService{
 final String url="http://192.168.1.24:5000/api/v1/auth/login";
  Future<Map<String,dynamic>> login(String email,String password)async{
    try{
      final response=await http.post(Uri.parse(url),
          headers: {
        'Content-Type':"application/json",
            
      },
      body: jsonEncode({
        "email":email,
        "password":password
      }),
      );
      if(response.statusCode==200||response.statusCode==201){
      final data= jsonDecode(response.body);
      return {"success": true, "data": data};
      }
      else{
        return {
          "success": false,
          "message": "Login failed: ${response.statusCode}",
          "error": response.body
        };
      }
    }catch(e){
      return {"success": false, "message": "Error: $e"};
    }
  }

}
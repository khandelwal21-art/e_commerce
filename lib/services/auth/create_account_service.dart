import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class CreateAccountService extends GetxService{

  Future<Map<String,dynamic>> createAccount(
      String userName,
      String email,
      String password,
      String mobileNumber)async{
    try
    {
      final response=await http.post(
        Uri.parse(
            "http://192.168.1.24:5000/api/v1/auth/register"),
      headers: {
        "Content-Type":"application/json",
        "Accept": "application/json"
      },
      body:jsonEncode({
        "userName": userName,
        "email": email,
        "password": password,
        "phoneNumber": mobileNumber,
      }),
      );
      print(response.body);
      final Map<String,dynamic> resData=jsonDecode(response.body);
      if(response.statusCode==200||response.statusCode==201 &&
          resData["success"]==true){

        return {'success':true,"data":resData};
      }
      else{
        return {
          "success":false,
          "message":"Sign in  failed: ${resData['message']}",
          "error": response.body
        };
      }
    }
    catch(e){
      return {"success": false, "message": "Error: $e"};
    }
  }
}
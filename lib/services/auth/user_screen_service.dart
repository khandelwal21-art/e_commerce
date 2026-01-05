import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class UserScreenService extends GetxService{

  Future<Map<String,dynamic>> login(String email,String password)async{
    try{
      final response=await http.post(Uri.parse("http://192.168.1.24:5000/api/v1/auth/login"),
      headers: {
        "Content-Type":"application/json"
      },
      body: jsonEncode({
        "email":email,
        "password":password
      })
      );
      final Map<String,dynamic> resData=jsonDecode(response.body);
      print(resData);
      if(response.statusCode==200||
          response.statusCode==201 &&
              resData["success"]==true){
       return {"success":true,"data":resData};

      }
      else
        {
          return{
            "success":false,
            "message":resData["message"] ?? "Something went wrong",
            "error": response.body
          };
        }
    }catch(e){
      return {"success":false,"message": "Error: $e"};

    }
  }
}
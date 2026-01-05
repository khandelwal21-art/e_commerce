import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ForgetPasswordService extends GetxService{
  Future<Map<String,dynamic>> forgetPassword(String email)async
  {
    try{
      final response=await http.post(
          Uri.parse(
              "http://192.168.1.24:5000/api/v1/auth/forget",
          ),
          headers: {
            "Content-Type":"application/json"
          },
          body: jsonEncode(
          {
            "email": email
          }
          ),
      );
      final Map<String,dynamic> data=jsonDecode(response.body);
      if(response.statusCode==200||response.statusCode==201
          && data["status"]=="success")
      {
        return {"status":"success","data":data};
  }
  else{
  return{"status":"error","message":data["message"]};
  }

    }catch(e){
      return {"status":"error","message":e.toString()};
    }
  }

  }

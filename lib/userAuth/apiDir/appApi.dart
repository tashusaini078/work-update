import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:keshva_credit_update/animation.dart';
import 'package:shared_preferences/shared_preferences.dart';
const BASEURL = 'https://keshvacredit.com/api/v1/employee/api';

class api {
   Future<void>savedata({
     required String name,
     required String department,
     required String message,
   })
   async{
     final url =Uri.parse("https://keshvacredit.com/api/v1/employee/dailyRepost");

     final response = await http.post( url,
     body: {
       "name" : name,
       "department" : department,
       "message" : message,
     },
     );
     if (response.statusCode== 200 || response.statusCode==201)
     {
       print("server response:${response.statusCode}");
       print('employee details:${response.body}');
     }
     else
     {
       print('server response:${response.statusCode}');
     }

   }


   Future<dynamic> login({
     required String username,
     required String password,
   }) async {
     try {
       final response = await http.post(
         Uri.parse("${BASEURL}/employee/Login"),
         headers: {
           "Content-Type": "application/json"
         },
         body: jsonEncode({
           'username': username,
           'password': password,
         },
       ));

       print('Status Code: ${response.statusCode}');
       print('Response Body: ${response.body}');

       if (response.statusCode == 201 || response.statusCode == 200) {
         var data = jsonDecode(response.body);

         if (data['token'] != null) {
           final prefs = await SharedPreferences.getInstance();
           await prefs.setString("token", data["token"]);
           await prefs.setString("userName", data["userName"]);
           print(data["userName"]);
         }

         return data;
       } else {
         print('Server Error: ${response.body}');
         return null;
       }
     } catch (e) {
       print('Network Error: $e');
       return null;
     }
   }


   Future<dynamic> profile() async {
     final prefs = await SharedPreferences.getInstance();
     String? token = prefs.getString("token");
     String? username = prefs.getString("username");

     if (token == null || username == null) {
       print("token or username not found");
       return null;
     }

     try {
       final response = await http.post(
         Uri.parse("${BASEURL}/employee/Login"),
         headers: {
           "Content-Type": "application/json",
           "Authorization": "Bearer $token",
         },
         body: jsonEncode({
           "username": username,
         }),
       );
       print("server response:${response.statusCode}");
       print("response body:${response.body}");

       if (response.statusCode == 200 || response.statusCode == 201) {
         return jsonDecode(response.body);
       } else {
         print('Server error: ${response.statusCode}');
         return null;
       }

     } catch (e) {
       print("Network Error: $e");
       return null;
     }
   }
   Future<dynamic>allupdate()async{
     final prefs = await SharedPreferences.getInstance();
     String? token= prefs.getString("token");
     String? userName=prefs.getString("userName");


     final response= await http.post(
         Uri.parse("https://keshvacredit.com/api/v1/employee/api/employee/Data"),
       headers: {
         "Content-Type": "application/json"
       },
       body: jsonEncode({
         "username": userName,
         "token" : token

       }),
     );

     print("response body: ${response.body}");
     final data = jsonDecode(response.body);
     print("count ${data["count"]}");

     return data;
   }

}
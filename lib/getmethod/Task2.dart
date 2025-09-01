
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Apione extends StatefulWidget {
  const Apione({super.key});

  @override
  State<Apione> createState() => _ApioneState();
}

class _ApioneState extends State<Apione> {
  Map<String,dynamic> bodyData={};
  Future<Screen> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://dog.ceo/api/breeds/image/random"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Screen.fromJson(bodyData);
      }else{
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Get data:"),
      ),
      body: FutureBuilder(future: getDetails(), builder:(BuildContext context,snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error:${snapshot.error}");
        } else if (snapshot.hasData) {
          return Column(
            children: [
              Text("message:${bodyData["message"]}".toString()),
              Text("status:${bodyData["status"]}"),

            ],
          );
        }
        else{
          return Text("No data found");
        }
      }),
    );
  }
}
class Screen {
  String? message;
  String? status;

  Screen({this.message, this.status});

  Screen.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
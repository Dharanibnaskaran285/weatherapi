
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Apitwo extends StatefulWidget {
  const Apitwo({super.key});

  @override
  State<Apitwo> createState() => _ApitwoState();
}

class _ApitwoState extends State<Apitwo> {
  Map<String,dynamic> bodyData={};
  Future<Screen2> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://api.ipify.org/?format=json"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Screen2.fromJson(bodyData);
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
              Text("ip:${bodyData["ip"]}".toString()),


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
class Screen2 {
  String? ip;

  Screen2({this.ip});

  Screen2.fromJson(Map<String, dynamic> json) {
    ip = json['ip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ip'] = this.ip;
    return data;
  }
}
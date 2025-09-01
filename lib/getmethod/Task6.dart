
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Apifive extends StatefulWidget {
  const Apifive({super.key});
  @override
  State<Apifive> createState() => _ApifiveState();
}
class _ApifiveState extends State<Apifive> {
  Map<String,dynamic> bodyData={};
  Future<Screen6> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://official-joke-api.appspot.com/random_joke"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Screen6.fromJson(bodyData);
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
      body: FutureBuilder(future: getDetails(),
          builder:(BuildContext context,snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error:${snapshot.error}");
        } else if (snapshot.hasData) {
          return Column(
            children: [
              Text("type:${bodyData["type"]}".toString()),
              Text("setup:${bodyData["setup"]}".toString()),
              Text("punchline:${bodyData["punchline"]}".toString()),
              Text("id:${bodyData["id"]}".toString()),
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
class Screen6 {
  String? type;
  String? setup;
  String? punchline;
  int? id;

  Screen6({this.type, this.setup, this.punchline, this.id});

  Screen6.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    setup = json['setup'];
    punchline = json['punchline'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['setup'] = this.setup;
    data['punchline'] = this.punchline;
    data['id'] = this.id;
    return data;
  }
}
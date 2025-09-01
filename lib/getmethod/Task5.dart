import 'dart:convert';
import 'package:http/http.dart' as http;

import 'package:apimeth/getmethod/Task2.dart';
import 'package:flutter/material.dart';

import 'Task4.dart';
class Apithree extends StatefulWidget {
  const Apithree({super.key});

  @override
  State<Apithree> createState() => _ApithreeState();
}

class _ApithreeState extends State<Apithree> {
 Map<String,dynamic> bodydata={};
 Future<Screen3> getdetails()async{
   try{
     var apiResponse= await http.get(Uri.parse("https://ipinfo.io/161.185.160.93/geo"));
     bodydata=jsonDecode(apiResponse.body);
     if(apiResponse.statusCode==200){
       return Screen3.fromJson(bodydata);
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
      body: FutureBuilder(future: getdetails(), builder:(BuildContext context,snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error:${snapshot.error}");
        } else if (snapshot.hasData) {
          return Column(
            children: [
              Text("ip:${bodydata["ip"]}".toString()),
              Text("city:${bodydata["city"]}"),
              Text("region:${bodydata["region"]}".toString()),
              Text("country:${bodydata["country"]}".toString()),
              Text("loc:${bodydata["loc"]}".toString()),
              Text("org:${bodydata["org"]}".toString()),
              Text("postal:${bodydata["postal"]}"),
              Text("timezone:${bodydata["timezone"]}"),
              Text("readme:${bodydata["readme"]}".toString()),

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
class Screen3 {
  String? ip;
  String? city;
  String? region;
  String? country;
  String? loc;
  String? org;
  String? postal;
  String? timezone;
  String? readme;

  Screen3(
      {this.ip,
        this.city,
        this.region,
        this.country,
        this.loc,
        this.org,
        this.postal,
        this.timezone,
        this.readme});

  Screen3.fromJson(Map<String, dynamic> json) {
    ip = json['ip'];
    city = json['city'];
    region = json['region'];
    country = json['country'];
    loc = json['loc'];
    org = json['org'];
    postal = json['postal'];
    timezone = json['timezone'];
    readme = json['readme'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ip'] = this.ip;
    data['city'] = this.city;
    data['region'] = this.region;
    data['country'] = this.country;
    data['loc'] = this.loc;
    data['org'] = this.org;
    data['postal'] = this.postal;
    data['timezone'] = this.timezone;
    data['readme'] = this.readme;
    return data;
  }
}

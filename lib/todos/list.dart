import 'dart:convert';
import 'package:apimeth/todos/todos.dart';
import 'package:apimeth/todos/todos1.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Todosthree extends StatefulWidget {
  const Todosthree({super.key});

  @override
  State<Todosthree> createState() => _TodosthreeState();
}

class _TodosthreeState extends State<Todosthree> {
  Map<String,dynamic> bodyData={};
  List tos5=[];
  Future<List1> getDetails() async{
    try {
      var apiResponse = await http.get(
          Uri.parse("https://api.zippopotam.us/us/33162"));
      bodyData = jsonDecode(apiResponse.body);
      tos5=bodyData["country"];
      print(apiResponse.statusCode);
      print(List1);
      if (apiResponse.statusCode == 200) {
        print(bodyData);
        return  List1.fromJson(bodyData);

      }
      else{
        print(apiResponse.statusCode);
        throw Exception("Failed to load data");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  //function expression
  late final f5=  getDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todos API List"),
      ),
      body: FutureBuilder(future: f5, builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }
        else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }
        else if(snapshot.hasData){
          return ListView.builder(
              itemCount: tos5.length,
              itemBuilder: (
                  BuildContext context,index){

                return Column(
                  children: [
                    Text("country:${bodyData["country"]}"),
                    Text("postcode:${bodyData["postcode"]}"),

                    Text("place name:${tos5[index]["place name"]}"),
                    Text("longitude:${tos5[index]["longitude"]}"),
                    Text("latitude:${tos5[index]["latitude"]}"),
                    Text("state:${tos5[index]["state"]}"),
                    Text("state abbreviation:${tos5[index]["state abbreviation"]}"),

                  ],
                );
              });
        }
        else{
          return Text("No data found");
        }
      }),
    );
  }
}
class List1 {
  String? country;
  String? countryAbbreviation;
  String? postCode;
  List<Places>? places;

  List1({this.country, this.countryAbbreviation, this.postCode, this.places});

  List1.fromJson(Map<String, dynamic> json) {
    country = json['country'];
    countryAbbreviation = json['country abbreviation'];
    postCode = json['post code'];
    if (json['places'] != null) {
      places = <Places>[];
      json['places'].forEach((v) {
        places!.add(new Places.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['country'] = this.country;
    data['country abbreviation'] = this.countryAbbreviation;
    data['post code'] = this.postCode;
    if (this.places != null) {
      data['places'] = this.places!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Places {
  String? placeName;
  String? longitude;
  String? latitude;
  String? state;
  String? stateAbbreviation;

  Places(
      {this.placeName,
        this.longitude,
        this.latitude,
        this.state,
        this.stateAbbreviation});

  Places.fromJson(Map<String, dynamic> json) {
    placeName = json['place name'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    state = json['state'];
    stateAbbreviation = json['state abbreviation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['place name'] = this.placeName;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['state'] = this.state;
    data['state abbreviation'] = this.stateAbbreviation;
    return data;
  }
}

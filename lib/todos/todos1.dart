import 'dart:convert';
import 'package:apimeth/todos/todos.dart';
import 'package:apimeth/todos/todos1.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Todosone extends StatefulWidget {
  const Todosone({super.key});

  @override
  State<Todosone> createState() => _TodosoneState();
}

class _TodosoneState extends State<Todosone> {
  Map<String,dynamic> bodyData={};
  List tod1=[];
  Future<List1> getDetails() async{
    try {
      var apiResponse = await http.get(
          Uri.parse("https://api.nationalize.io/?name=nathaniel"));
      bodyData = jsonDecode(apiResponse.body);
      tod1=bodyData["country"];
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
              itemCount: tod1.length,
              itemBuilder: (
                 BuildContext context,index){

                return Column(
                  children: [
                    Text("count:${bodyData["count"]}"),
                    Text("name:${bodyData["name"]}"),

                    Text("country Id:${tod1[index]["country Id"]}"),
                    Text("probability:${tod1[index]["probability"]}"),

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
  int? count;
  String? name;
  List<Country>? country;

  List1({this.count, this.name, this.country});

  List1.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    name = json['name'];
    if (json['country'] != null) {
      country = <Country>[];
      json['country'].forEach((v) {
        country!.add(new Country.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['name'] = this.name;
    if (this.country != null) {
      data['country'] = this.country!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Country {
  String? countryId;
  double? probability;

  Country({this.countryId, this.probability});

  Country.fromJson(Map<String, dynamic> json) {
    countryId = json['country_id'];
    probability = json['probability'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['country_id'] = this.countryId;
    data['probability'] = this.probability;
    return data;
  }
}
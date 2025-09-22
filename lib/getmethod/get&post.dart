import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class getpost extends StatefulWidget {
  const getpost({super.key});

  @override
  State<getpost> createState() => _getpostState();
}

class _getpostState extends State<getpost> {
  TextEditingController ctrl1=TextEditingController();
  TextEditingController ctrl2=TextEditingController();
  TextEditingController ctrl3=TextEditingController();
  TextEditingController ctrl4=TextEditingController();
  TextEditingController ctrl5=TextEditingController();
  TextEditingController ctrl6=TextEditingController();

  var response={};
  String message="";
  saveDetails() async{
    try{
      var Response= await http.post(Uri.parse("http://92.205.109.210:8051/api/create"),
          headers:{"Content-Type" : "application/json"},
          body:jsonEncode({
            "studentId" : ctrl1.text,
            "name":ctrl2.text,
            "rollno":ctrl3.text,
            "year":ctrl4.text,
            "department":ctrl5.text,
            "gender":ctrl6.text,
          })
      );

      if(Response.statusCode==201){
        setState(() {
          response=jsonDecode(Response.body);
          message=response["message"];
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        ctrl1.clear();
        ctrl2.clear();
        ctrl3.clear();
        ctrl4.clear();
        ctrl5.clear();
        ctrl6.clear();
      }
      else{
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  Map<String,dynamic> bodyData={};
  List item=[];
  Future<Classten> getDetails() async{
    try {
      var apiResponse = await http.get(
          Uri.parse("http://92.205.109.210:8051/api/getall"));
      bodyData=jsonDecode(apiResponse.body);
      item=bodyData["data"];
      if (apiResponse.statusCode ==201) {
        return Classten.fromJson(bodyData);
      }
      else {
        throw Exception("Failed to get data");
      }
    }
    catch(error){
      throw Exception(error);
    }
  }
  //Delete record
  delete(int id) async{
    try {
      var apiResponse = await http.post(
          Uri.parse("http://92.205.109.210:8051/api/delete/$id"));
      var bodyData=jsonDecode(apiResponse.body) ;
      if(apiResponse.statusCode==200)
      {
        setState(() {
          message=bodyData["message"];
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        print("item deleted");
        setState(() {
          f1=getDetails();
        });
      }
      else{
        throw Exception("Failed to delete item");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  late  var f1=getDetails();

  Future<void> update(int id) async {
    try {
      var response = await http.post(
        Uri.parse("http://92.205.109.210:8051/api/update/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "studentId": ctrl1.text,
          "name": ctrl2.text,
          "rollno": ctrl3.text,
          "year": ctrl4.text,
          "department": ctrl5.text,
          "gender": ctrl6.text,
        }),
      );
      var bodyData = jsonDecode(response.body);
      if (response.statusCode == 200) {
        setState(() {
          message = bodyData["message"];
          f1 = getDetails();
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      } else {
        throw Exception("Failed to update data");
      }
    } catch (e) {
      throw Exception(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Center(
          child: Text("API DATA",style: TextStyle(
            fontSize: 20,color: Colors.black87
          ),),
        ),
      ),
      body:SingleChildScrollView(
               child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl1,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person_remove_outlined),
                    hintText: "Enter Student Id",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl2,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.drive_file_rename_outline),
                    hintText: "Enter Student Name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl3,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.menu),
                    hintText: "Enter Student Rollno",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl4,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today),
                    hintText: "Enter Student year",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl5,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.school),
                    hintText: "Enter Student Dept",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: ctrl6,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.wc),
                    hintText: "Enter Student Gender",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                saveDetails();
              },style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.black,
                elevation: 9,
              ), child: Text("POST",style: TextStyle(fontWeight: FontWeight.bold),)),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Student Record",style: TextStyle(
                  fontSize: 25,color: Colors.blue),),
            ),
            FutureBuilder(future: getDetails(), builder: (BuildContext context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return Center(child: CircularProgressIndicator());
              }
              else if(snapshot.hasError){
                return Text("Error:${snapshot.error}");
              }
              else if(snapshot.hasData){
                return SizedBox(
                 height: 600,
                  child: ListView.builder(
                   // physics:  NeverScrollableScrollPhysics(),
                    itemCount: item.length,
                    itemBuilder: (BuildContext Context,index){
                      return Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomRight: Radius.circular(10)
                              )
                      ),
                            child: Card(
                              elevation: 9,
                              color: Colors.blueGrey,
                              child: ListTile(
                                title: Column(
                                  children: [
                                    Column(
                                      children: [
                                        Row(
                                          children: [
                                            Padding(
                                              padding: const EdgeInsets.only(left: 260),
                                              child: InkWell(
                                                onTap: (){
                                                  ctrl1.text=item[index]["studentId"].toString();
                                                  ctrl2.text=item[index]["name"];
                                                  ctrl3.text=item[index]["rollno"];
                                                  ctrl4.text=item[index]["year"];
                                                  ctrl5.text=item[index]["department"];
                                                  ctrl6.text=item[index]["gender"];
                                                  showDialog(context: context,
                                                      builder: (context){
                                                    return AlertDialog(
                                                      title: Column(
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl1,
                                                              decoration: InputDecoration(
                                                                labelText: "Id",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl2,
                                                              decoration: InputDecoration(
                                                                labelText: "studentId",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl3,
                                                              decoration: InputDecoration(
                                                                labelText: "name",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl3,
                                                              decoration: InputDecoration(
                                                                labelText: "rollno",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl4,
                                                              decoration: InputDecoration(
                                                                labelText: "year",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl5,
                                                              decoration: InputDecoration(
                                                                labelText: "dept",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: ctrl6,
                                                              decoration: InputDecoration(
                                                                labelText: "gender",
                                                                border: OutlineInputBorder(),
                                                              ),
                                                            ),
                                                          ),

                                                          ElevatedButton(onPressed: (){
                                                            setState(() {
                                                             // updateStudent(item [index]["id"]["name"]["rollno"]["department"]["year"]["gender"]);
                                                              update(item[index]["studentId"]);
                                                            });
                                                            Navigator.pop(context);
                                                          },style: ElevatedButton.styleFrom(
                                                            backgroundColor: Colors.blueGrey,
                                                            foregroundColor: Colors.black,
                                                            elevation: 9,
                                                          ), child: Text("update"))
                                                        ],
                                                      ),
                                                    );
                                                  });
                                                },
                                                  child: Icon(Icons.edit)),
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: InkWell( onTap: (){
                                                showDialog(context: context,
                                                    builder: (context){
                                                  return AlertDialog(
                                                    title: Column(
                                                      children: [
                                                        Text(" delete this item"),
                                                        Row(
                                                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                          children: [
                                                            ElevatedButton(onPressed: (){
                                                              setState(() {
                                                                delete(item[index]["studentId"]);
                                                              });
                                                               Navigator.pop(context);
                                                            },style: ElevatedButton.styleFrom(
                                                               backgroundColor: Colors.blue,
                                                               foregroundColor: Colors.black,
                                                                elevation: 9), child: Text("yes")),
                                                            ElevatedButton(onPressed: (){
                                                             Navigator.pop(context);
                                                            },style: ElevatedButton.styleFrom(
                                                                backgroundColor: Colors.cyan,
                                                                foregroundColor: Colors.black,
                                                                elevation: 9), child: Text("NO"))
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  );
                                                });
                                              },
                                                  child: Icon(Icons.delete)),
                                            ),
                                          ],
                                        ),
                                        Text("id: ${item[index]["_id"]}".toString()),
                                        Text("studentId: ${item[index]["studentId"]}".toString()),
                                        Text("name: ${item[index]["name"]}".toString()),
                                        Text("rollno: ${item[index]["rollno"]}".toString()),
                                        Text("year: ${item[index]["year"]}".toString()),
                                        Text("department: ${item[index]["department"]}".toString()),
                                        Text("gender: ${item[index]["gender"]}".toString()),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          )
                        ],
                      );
                    }
                    ),
                );
              }
              else{
                return Text("No Data found");
              }
            }),
          ],
        ),
      ) ,
    );
  }
}
class Classten {
  List<Data>? data;

  Classten({this.data});

  Classten.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  int? studentId;
  String? name;
  String? rollno;
  String? year;
  String? department;
  String? gender;
  int? iV;

  Data(
      {this.sId,
        this.studentId,
        this.name,
        this.rollno,
        this.year,
        this.department,
        this.gender,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    studentId = json['studentId'];
    name = json['name'];
    rollno = json['rollno'];
    year = json['year'];
    department = json['department'];
    gender = json['gender'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['studentId'] = this.studentId;
    data['name'] = this.name;
    data['rollno'] = this.rollno;
    data['year'] = this.year;
    data['department'] = this.department;
    data['gender'] = this.gender;
    data['__v'] = this.iV;
    return data;
  }
}

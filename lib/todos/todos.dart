import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class TodoList extends StatefulWidget {
  const TodoList({super.key});

  @override
  State<TodoList> createState() => _TodoListState();
}

class _TodoListState extends State<TodoList> {
  Map<String,dynamic> bodyData={};
  List tods1=[];
  Future<TodoClass> getDetails() async{
    try {
      var apiResponse = await http.get(
          Uri.parse("https://api.nationalize.io/?name=nathaniel"));
      bodyData = jsonDecode(apiResponse.body);
      tods1=bodyData["todos"];
      print(apiResponse.statusCode);
      print(tods1);
      if (apiResponse.statusCode == 200) {
        print(bodyData);
        return  TodoClass.fromJson(bodyData);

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
  late final f1=  getDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo API List"),
      ),
      body: FutureBuilder(future: f1, builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }
        else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }
        else if(snapshot.hasData){
          return ListView.builder(
              itemCount: tods1.length,
              itemBuilder: (context,index){

                return Column(
                  children: [
                    Text("Id:${tods1[index]["id"]}"),
                    Text("Todo:${tods1[index]["todo"]}"),
                    Text("Completed:${tods1[index]["completed"]}"),
                    Text("UserId:${tods1[index]["userId"]}"),
                    Text("Total:${bodyData["total"]}"),
                    Text("Skip:${bodyData["skip"]}"),
                    Text("Limit:${bodyData["limit"]}"),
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


class TodoClass {
  List<Todos>? todos;
  int? total;
  int? skip;
  int? limit;

  TodoClass({this.todos, this.total, this.skip, this.limit});

  TodoClass.fromJson(Map<String, dynamic> json) {
    if (json['todos'] != null) {
      todos = <Todos>[];
      json['todos'].forEach((v) {
        todos!.add(new Todos.fromJson(v));
      });
    }
    total = json['total'];
    skip = json['skip'];
    limit = json['limit'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.todos != null) {
      data['todos'] = this.todos!.map((v) => v.toJson()).toList();
    }
    data['total'] = this.total;
    data['skip'] = this.skip;
    data['limit'] = this.limit;
    return data;
  }
}

class Todos {
  int? id;
  String? todo;
  bool? completed;
  int? userId;

  Todos({this.id, this.todo, this.completed, this.userId});

  Todos.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    todo = json['todo'];
    completed = json['completed'];
    userId = json['userId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['todo'] = this.todo;
    data['completed'] = this.completed;
    data['userId'] = this.userId;
    return data;
  }
}
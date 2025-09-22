import 'package:apimeth/Task3.dart';
import 'package:apimeth/getmethod/Task4.dart';
import 'package:apimeth/getmethod/Task5.dart';
import 'package:apimeth/getmethod/Task6.dart';
import 'package:apimeth/getmethod/task.dart';
import 'package:apimeth/todos/todos1.dart';
import 'package:apimeth/todos/todos2.dart';
import 'package:flutter/material.dart';

import 'Task/taskone.dart';
import 'e commerce/product.dart';
import 'getmethod/Task2.dart';
import 'getmethod/get&post.dart';
import 'getmethod/weather.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
     home: getpost(),
    );
  }
}




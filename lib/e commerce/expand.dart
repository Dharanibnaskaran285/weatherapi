import 'dart:convert';
import 'package:apimeth/e%20commerce/product.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

List<Map<String, dynamic>> cartList = [];

class s2 extends StatefulWidget {
  final int id;
  const s2({super.key, required this.id});

  @override
  State<s2> createState() => _s2State();
}

class _s2State extends State<s2> {
  Map<String, dynamic>? product;
  int count = 1;

  Future<dynamic> guess() async {
    var res = await http.get(
      Uri.parse("https://fakestoreapi.com/products/${widget.id}"),
    );
    if (res.statusCode == 200) {
      var data = jsonDecode(res.body);
      product = data;
      return data;
    } else {
      throw Exception("Failed to load product");
    }
  }

  @override
  void initState() {
    super.initState();
    guess();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product ${widget.id}"),
      ),
      body: FutureBuilder(
        future: guess(),
        builder: (BuildContext context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Text("Error: ${snapshot.error}");
          } else if (snapshot.hasData) {
            var data = snapshot.data as Map<String, dynamic>;
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Image.network(
                        data["image"] ?? "",
                        height: 200,
                        width: 200,
                        fit: BoxFit.contain,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Title: ${data["title"]}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text("Price: ${data["price"].toString()}",
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 8),
                    Text("Description: ${data["description"]}"),
                    const SizedBox(height: 8),
                    Text(
                        "Rating: ${data["rating"]["rate"]} (${data["rating"]["count"]} reviews)"),
                  ],
                ),
              ),
            );
          } else {
            return const Text("Something went wrong");
          }
        },
      ),
    );
  }
}
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Taksone extends StatefulWidget {
  const Taksone({super.key});

  @override
  State<Taksone> createState() => _TaksoneState();
}

class _TaksoneState extends State<Taksone> {
  String? selectedValue;
  String? selectedValue2;

  Future<List<dynamic>> getApi() async {
    try {
      var apiRes = await http.get(
        Uri.parse("http://92.205.109.210:8031/Test/getUserType"),
      );

      if (apiRes.statusCode == 200 || apiRes.statusCode == 201) {
        final decoded = jsonDecode(apiRes.body);
        if (decoded is Map && decoded.containsKey("list")) {
          return decoded["list"] as List<dynamic>;
        } else {
          throw Exception("Unexpected JSON structure");
        }
      } else {
        throw Exception("Error: ${apiRes.statusCode}");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> postData() async {
    try {
      var apiRes = await http.post(
        Uri.parse("http://92.205.109.210:8031/Test/InsertTestDtls"),
        headers: {
          'Content-Type': 'application/json; charset=utf-8',
        },
        body: jsonEncode({
          "userType": selectedValue,
          "userSubType": selectedValue2,
          "is_student": 0,
        }),
      );

      if (apiRes.statusCode == 200 || apiRes.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Data submitted successfully")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error: ${apiRes.statusCode}")),
        );
      }
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Exception: $error")),
      );
    }
  }
  Future<List<dynamic>> getApirecord() async {
    try {
      var apiRes = await http.get(
        Uri.parse("http://92.205.109.210:8031/Test/GetSavedRecord"),
      );

      if (apiRes.statusCode == 200 || apiRes.statusCode == 201) {
        final decoded = jsonDecode(apiRes.body);
        if (decoded is Map && decoded.containsKey("list")) {
          return decoded["list"] as List<dynamic>;
        } else {
          throw Exception("Unexpected JSON structure");
        }
      } else {
        throw Exception("Error: ${apiRes.statusCode}");
      }
    } catch (e) {
      throw Exception(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(title: Text("DropDown")),
      body: FutureBuilder<List<dynamic>>(
        future: getApi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            var data = snapshot.data!;
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text("user :",style: TextStyle(fontSize: 18),),
                                DropdownButton<String>(
                                  borderRadius: BorderRadius.circular(10),
                                  hint: Text("Select User Type"),
                                  value: selectedValue,
                                  items: data.map<DropdownMenuItem<String>>((item) {
                                    return DropdownMenuItem<String>(
                                      value: item["userType"].toString(),
                                      child: Text(item["userType"]),
                                    );

                                  }).toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue = value;
                                    });
                                  },
                                ),
                              ],
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                Text("user subtype :",style: TextStyle(fontSize: 18),),
                                DropdownButton<String>(
                                  hint: Text("Select User SubType"),
                                  value: selectedValue2,
                                  items: data.map<DropdownMenuItem<String>>((item) {
                                    return DropdownMenuItem<String>(
                                      value: item["userType"].toString(),
                                      child: Text(item["userType"]),
                                    );
                                  }).toList(),
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue2 = value;
                                    });
                                  },
                                ),
                              ],
                            ),
                            SizedBox(height: 20),
                            ElevatedButton(
                              onPressed: () {
                                if (selectedValue != null && selectedValue2 != null) {
                                  postData();
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Please select both values")),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,

                              ),
                              child: Text("Submit"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Text("Selected user:",style: TextStyle(fontSize: 20),)),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.green[100],
                      borderRadius: BorderRadius.circular(10)
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [

                        Text("userType: ${selectedValue ?? "None"}",style: TextStyle(fontSize: 18),),
                        Text("userSubType: ${selectedValue2 ?? "None"}",style: TextStyle(fontSize: 18),),
                        Text("is_student : 0",style: TextStyle(fontSize: 18),)
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Align(
                    alignment: Alignment.bottomLeft,
                    child: Text(
                      "Saved Records:",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                SizedBox(height: 10),
                Expanded(
                  child: FutureBuilder<List<dynamic>>(
                    future: getApirecord(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return Center(child: CircularProgressIndicator());
                      } else if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
                        var records = snapshot.data!;
                        return ListView.builder(
                          itemCount: records.length,
                          itemBuilder: (context, index) {
                            var record = records[index];
                            return Card(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 3,
                              margin: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                              child: ListTile(

                                title: Text(
                                  "UserType: ${record["userType"]}",
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text("UserSubType: ${record["userSubType"]}"),
                                    Text("Is Student: ${record["is_student"]}"),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      } else {
                        return Center(child: Text("No Records Found"));
                      }
                    },
                  ),
                ),

              ],
            );
          } else {
            return Center(child: Text("No Data"));
          }
        },
      ),
    );
  }
}
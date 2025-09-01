import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Weather extends StatefulWidget {
 const Weather({super.key});
  @override
  State<Weather> createState()=> _WeatherState();
}
class _WeatherState extends State<Weather> {
  TextEditingController ctrl1=TextEditingController();
 // late final f1=  getDetails();

  var city="";
  Map<String,dynamic> bodyData={};
    getDetails() async{
      city=ctrl1.text;
      print("city name is $city");

      try {
      var apiResponse = await http.get(
          Uri.parse("https://api.openweathermap.org/data/2.5/weather?q=$city&appid=472abf555d54c5f397057947f07655e3"));


      if (apiResponse.statusCode == 200) {
        setState(() {
          bodyData=jsonDecode(apiResponse.body);
        });
        print(bodyData);
        return bodyData;
      }
      else {
        throw Exception("Failed to get data");
      }
    }
    catch(error){
      throw Exception(error);
    }
  }

  String getTemp(){
  try{
    var temp_kelvin= bodyData["main"]["temp"];
    var temp_celcius=temp_kelvin-273.15;
    return temp_celcius.toStringAsPrecision(4);
  }
  catch(_){
    return "null";
  }

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text(" Weather",style: TextStyle(fontWeight: FontWeight.bold,color: Colors.blueAccent),)),
       // backgroundColor: Colors.transparent,
      ),
     // extendBodyBehindAppBar: true,

      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage("assets/img_1.png"),
            fit: BoxFit.fill
            )
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                          controller: ctrl1,
                          decoration: InputDecoration(
                            labelText: "Enter City Name",
                border: OutlineInputBorder(),
                          )
                          ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                getDetails();
                ctrl1.clear();
              }, child: Text("get weather",style:TextStyle(fontWeight: FontWeight.bold,color: Colors.black),)),
            ),
            SizedBox(height: 10,),
            bodyData.isNotEmpty?
            Column(

              children: [
                Text(bodyData["name"]??"No Data"),
                Row(
                  children: [
                    Text(getTemp()),
                    Text("°C"),
                  ],
                ),
              ],
            ):Text("Please enter city")
          ],
        ),


      )
      // FutureBuilder(future: getDetails(), builder: (BuildContext context,snapshot){
      //   if(snapshot.connectionState==ConnectionState.waiting){
      //     return CircularProgressIndicator();
      //   }
      //   else if(snapshot.hasError){
      //     return Text("Error:${snapshot.error}");
      //   }
      //   else if(snapshot.hasData){
      //     return Column(
      //       children: [
      //         Text(bodyData["name"]),
      //         Text(bodyData["coord"]["lat"].toString()),
      //         Text(bodyData["coord"]["lon"].toString()),
      //         Text(bodyData["main"]["temp"].toString()),
      //         Text(bodyData["main"]["pressure"].toString()),
      //         Text(bodyData["main"]["humidity"].toString()),
      //         Text(bodyData["wind"]["speed"].toString()),
      //         // Text("lon:${bodyData["coord"]["lon"].toString()}"),
      //         // Text("lat:${bodyData["coord"]["lat"].toString()}"),
      //         // Text("Name:${bodyData["name"]}"),
      //         // Text("id:${bodyData["weather"]["id"].toString()}"),
      //         // Text("main:${bodyData["weather"]["main"]}".toString()),
      //         // Text("description:${bodyData["weather"]["description"]}".toString()),
      //         // Text("icon:${bodyData["weather"]["icon"]}".toString()),
      //         // Text("base:${bodyData["base"]}".toString()),
      //         // Text("temp:${bodyData["main"]["temp"]}"),
      //         // Text("feels_like:${bodyData["main"]["feels_like"]}"),
      //         // Text("temp_min:${bodyData["main"]["temp_min"]}"),
      //         // Text("temp_max:${bodyData["main"]["temp_max"]}"),
      //         // Text("pressure:${bodyData["main"]["pressure"]}"),
      //         // Text("humidity:${bodyData["main"]["humidity"]}"),
      //         // Text("sea_level:${bodyData["main"]["sea_level"]}"),
      //         // Text("grnd_level:${bodyData["main"]["grnd_level"]}"),
      //         // Text("visibility:${bodyData["visibility"]}"),
      //         // Text("speed:${bodyData["wind"]["speed"]}"),
      //         // Text("deg:${bodyData["wind"]["deg"]}"),
      //         // Text("gust:${bodyData["wind"]["gust"]}"),
      //         // Text("all:${bodyData["clouds"]["all"]}"),
      //         // Text("dt:${bodyData["dt"]}"),
      //         // Text("country:${bodyData["sys"]["country"]}".toString()),
      //         // Text("sunrise:${bodyData["sys"]["sunrise"]}"),
      //         // Text("sunset:${bodyData["sys"]["sunset"]}"),
      //         // Text("timezone:${bodyData["timezone"]}"),
      //         // Text("id:${bodyData["id"]}"),
      //         // Text("name:${bodyData["name"]}".toString()),
      //         // Text("cod:${bodyData["cod"]}")
      //       ],
      //     );
      //   }
      //   else{
      //     return Text("No Data found");
      //   }
      // }) ,
    );
  }
}

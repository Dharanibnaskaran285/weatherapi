import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'expand.dart';
class Product extends StatefulWidget {
  const Product({super.key});
  @override
  State<Product> createState() => _ProductState();
}
class _ProductState extends State<Product> {
  Map<String,dynamic> bodydata={};
  List prd=[];
  int selectedIndex=0;
  Future<List<product>> getData() async{
    try{
      var apiResponse = await http.get(Uri.parse("https://fakestoreapi.com/products"));
      prd=jsonDecode(apiResponse.body);
      print(apiResponse.statusCode);
      print(prd);
      if(apiResponse.statusCode==200){
        return prd.map((pdt)=>product.fromJson(pdt)).toList();
      }
      else{
        throw Exception("Failed to get data");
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
        backgroundColor: Colors.cyan[200],
        title: Text("PRODUCTS"),
        actions: [
          Icon(Icons.more_vert)
        ],
      ),
      body: SingleChildScrollView(
      child: FutureBuilder(future: getData(), builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){

          return CircularProgressIndicator();
        }
        else if(snapshot.hasError){
          return Text("Error: ${snapshot.error}");
        }
        else if(snapshot.hasData){
          return SizedBox(
            height: 2000,
            child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,childAspectRatio: 0.8),
                itemCount: prd.length,
                itemBuilder:(BuildContext context,int index){
                  var data = snapshot.data;
                  return Card(
                    elevation: 8,
                    shape: RoundedRectangleBorder(),
                    child: InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>s2(id: prd[index]["id"],)));
                      },
                      child: Column(
                        children: [
                          Container(
                            height: 120,
                            width: 100,
                            decoration: BoxDecoration(
                              image: DecorationImage(image: AssetImage(b[index].image),fit: BoxFit.fill)
                            ),
                          ),
                          Column(
                            children: [
                              Text("${prd[index]["title"]}",style: TextStyle(fontSize: 14),overflow: TextOverflow.ellipsis,maxLines: 2,),
                              Text("${prd[index]["category"]}",style: TextStyle(fontSize: 12),),
                              Text("${prd[index]["price"]}",style: TextStyle(fontSize: 18),),
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                } ),
          );
        }
        else{
          return Text("No data found");
        }
      }),
      ),
    );
  }
}
class aim {
  String? image;
  String? text;
  aim(this.image,this.text);

}

List b= data.map((e)=>aim(e["image"], e["text"])).toList();
var data = [
  {"image":"assets/prd1.png","text":"fruit"},
  {"image":"assets/prd22.png","text":"durr"},
  {"image":"assets/prd3.png","text":"fruit"},
  {"image":"assets/prd4.png","text":"fruit"},
  {"image":"assets/prd5.png","text":"fruit"},
  {"image":"assets/prd6.png","text":"fruit"},
  {"image":"assets/prd7.png","text":"fruit"},
  {"image":"assets/prd8.png","text":"fruit"},
  {"image":"assets/prd9.png","text":"fruit"},
  {"image":"assets/prd10.png","text":"fruit"},
  {"image":"assets/prd11.png","text":"fruit"},
  {"image":"assets/prd12.png","text":"fruit"},
  {"image":"assets/prd13.png","text":"fruit"},
  {"image":"assets/prd14.png","text":"fruit"},
  {"image":"assets/prd15.png","text":"fruit"},
  {"image":"assets/prd16.png","text":"fruit"},
  {"image":"assets/prd18.png","text":"fruit"},
  {"image":"assets/prd19.png","text":"fruit"},
  {"image":"assets/prd20.png","text":"fruit"},
  {"image":"assets/prd21.png","text":"fruit"},

];

class product {
  int? id;
  String? title;
  double? price;
  String? description;
  String? category;
  String? image;
  Rating? rating;

  product(
      {this.id,
        this.title,
        this.price,
        this.description,
        this.category,
        this.image,
        this.rating});

  product.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    price = json['price'];
    description = json['description'];
    category = json['category'];
    image = json['image'];
    rating =
    json['rating'] != null ? new Rating.fromJson(json['rating']) : null;

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    // data['title'] = this.title;
    // data['price']= this.price;
    // data['description'] = this.description;
    // data['category'] = this.category;
    // data['image'] = this.image;
    if (this.rating != null) {
      data['rating']  = this.rating!.toJson();
    }
    return data;
  }
}

class Rating {
  double? rate;
  int? count;

  Rating({this.rate, this.count});
  Rating.fromJson(Map<String, dynamic> json) {
    rate = json['rate'];
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['rate'] = this.rate;
    data['count'] = this.count;
    return data;
  }
}

class Expand extends StatefulWidget {
  const Expand({super.key});

  @override
  State<Expand> createState() => _ExpandState();
}

class _ExpandState extends State<Expand> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

      ),
    );
  }
}

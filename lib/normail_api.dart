import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NormailApi extends StatefulWidget {
  const NormailApi({super.key});

  @override
  State<NormailApi> createState() => _NormailApiState();
}

class _NormailApiState extends State<NormailApi> {
  List<NormalModel> fetchData = [];
  Future<List<NormalModel>> getApi() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body.toString());
      fetchData.clear();
      for (Map<String, dynamic> i in data) {
        fetchData.add(NormalModel.fromJson(i));
      }
      return fetchData;
    } else {
      return fetchData;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getApi(),
        builder: (context, snapshot) {
          //if snapshot doen't has data then we will show this
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("${snapshot.hasError}"));
          } else if (!snapshot.hasData) {
            return Center(child: Text("No Data Found"));
          } else {
            var data = snapshot.data!;
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    child: Center(child: Text(data[index].id.toString())),
                  ),
                  title: Text(data[index].title.toString()),
                  subtitle: Text(data[index].body.toString()),
                );
              },
            );
          }
        },
      ),
    );
  }
}

//model for the normal APi
class NormalModel {
  int? id;
  String? title, body;
  //make a constructor for these field
  NormalModel({required this.id, required this.title, required this.body});
  //we will use Named Constructor for this Modle to convert json structor into dart object
  NormalModel.fromJson(Map<String, dynamic> json) {
    id = json["id"];
    title = json["title"];
    body = json["body"];
  }
  //now we will make a function to convert dart obj innto json structor
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data["id"] = id;
    data["title"] = title;
    data["body"] = body;
    return data;
  }
}

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api4 extends StatefulWidget {
  const Api4({super.key});

  @override
  State<Api4> createState() => _Api4State();
}

class _Api4State extends State<Api4> {
  List data = [];
  Future<List> getapi() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
    );
    if (response.statusCode == 200) {
      data = jsonDecode(response.body.toString());
      return data;
    } else {
      throw Exception("Failed to load data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getapi(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: Text("Data Loading..."));
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("No Data Found"));
          } else {
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, index) {
                var d = data[index];
                return Column(
                  children: [
                    RowData(title: "Name", value: data[index]["name"]),
                    RowData(title: "Address", value: d["address"]["city"]),
                    RowData(title: "Geo", value: d["address"]["geo"]["lat"]),
                  ],
                );
              },
            );
          }
        },
      ),
    );
  }
}

class RowData extends StatelessWidget {
  String title, value;
  RowData({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        Text(value),
      ],
    );
  }
}

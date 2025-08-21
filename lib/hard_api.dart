import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HardApi extends StatefulWidget {
  const HardApi({super.key});

  @override
  State<HardApi> createState() => _HardApiState();
}

class _HardApiState extends State<HardApi> {
  List<Photos> photos = [];
  Future<List<Photos>> getPhotos() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/photos"),
    );
    var data = jsonDecode(response.body.toString());
    photos.clear();
    if (response.statusCode == 200) {
      for (Map i in data) {
        Photos p = Photos(url: i["url"], id: i["id"], title: i["title"]);

        photos.add(p);
      }
      return photos;
    } else {
      return photos;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getPhotos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("${snapshot.hasError}"));
          } else if (!snapshot.hasData) {
            return Center(child: Text("No Data Found"));
          } else {
            var d = snapshot.data!;
            return ListView.builder(
              itemCount: photos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(d[index].url!.toString()),
                    onBackgroundImageError: (error, stackTrace) {
                      log("Image load error: $error");
                    },
                  ),
                  title: Text(d[index].title!),
                );
              },
            );
          }
        },
      ),
    );
  }
}

class Photos {
  int? id;
  String? url, title;
  Photos({required this.url, required this.id, required this.title});
}

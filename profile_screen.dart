import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Developer Profile"), centerTitle: true,
        titleTextStyle: TextStyle(fontWeight: FontWeight.bold),
        backgroundColor: Colors.blueAccent,
      ),

      body: Center(
        child: Container(
          margin: EdgeInsets.all(20),
          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              CircleAvatar(
                radius: 40,
                backgroundColor: Colors.blueAccent,
                child: Text(
                  "OP",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                  ),
                ),
              ),

              SizedBox(height: 10),

              Text(
                "Oishi Paul",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text("CSE - 63rd Batch"),
              Text("Sylhet, Bangladesh"),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  Column(
                    children: [
                      Text("12"),
                      Text("Posts"),
                    ],
                  ),

                  Column(
                    children: [
                      Text("340"),
                      Text("Followers"),
                    ],
                  ),

                  Column(
                    children: [
                      Text("98"),
                      Text("Following"),
                    ],
                  ),
                ],
              ),

              SizedBox(height: 20),

              Wrap(
                spacing: 5,
                children: [
                  Chip(label: Text("Flutter")),
                  Chip(label: Text("Dart")),
                  Chip(label: Text("UI/UX")),
                  Chip(label: Text("Git")),
                ],
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Follow"),
                  ),

                  ElevatedButton(
                    onPressed: () {},
                    child: Text("Message"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
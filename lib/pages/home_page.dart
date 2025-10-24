import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    // TODO: implement initState
    fetchUsers();
    super.initState();
  }

  List users = [];

  Future fetchUsers() async {
    final response = await http.get(
      Uri.parse('https://jsonplaceholder.typicode.com/users'),
      headers: {"Accept": "application/json"},
    );
    log(response.body);
    if (response.statusCode == 200) {
      setState(() {
        users = jsonDecode(response.body);
      });
    } else {
      SnackBar(
        content: Text(
          'Error fetching users: ${response.reasonPhrase} ${response.statusCode}',
        ),
        duration: Duration(seconds: 3),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];
          final address = user["address"];
          return ListTile(
            leading: CircleAvatar(child: Text(user["name"][0])),
            title: Text(
              user["name"],
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Username : ${user["username"]}",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  "Email : ${user["email"]}",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  "Number : ${user["phone"]}",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  "Website : ${user["website"]}",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  "Address : ${address["street"]}, ${address["suite"]}, ${address["city"]}, ${address["zipcode"]}",
                  style: TextStyle(color: Colors.grey),
                ),
                //     Text("Username : fahim", style: TextStyle(color: Colors.grey)),
              ],
            ),

            onTap: () {},
          );
        },
      ),
    );
  }
}

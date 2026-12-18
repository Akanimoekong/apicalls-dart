
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var client = http.Client();
  String mName = 'RealName';
  String email = 'N/A';
  String username = 'Username N/A';
  String phone = '070+++++++';
  String companyName = 'Company Name N/A';



  @override
  void initState() {
    getUserNew();
    super.initState();
  }

  void _incrementCounter() {
    setState(() {

    });
  }
  Future<void> getUserNew() async {
    try {
      final url = Uri.https('jsonplaceholder.typicode.com', '/users/1');

      final response = await client.get(url);

      if (response.statusCode == 200) {
        final decodedResponse =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
        debugPrint(decodedResponse.toString());

        setState(() {
          mName = decodedResponse['name'];
          username = decodedResponse['username'];
          email = decodedResponse['email'];
          phone= decodedResponse['phone'];
          companyName = decodedResponse['company']['name'];
        });
        debugPrint('Name: ${decodedResponse['name']}');
      } else {
        debugPrint('Request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  @override
  void dispose() {
    // Close the reusable client only when the widget is disposed
    client.close();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [Text('Name:'),  Text(mName),],),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Username:'),  Text(username),],),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Email:'),
              Text(email),],),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Phone Number:'),
              Text(phone),],),


          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('CompanyName:'),
              Text(companyName),],),
      ],),
      floatingActionButton: FloatingActionButton(
        onPressed: (){getUserNew();},
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

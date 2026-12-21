import 'dart:convert';

import 'package:apilessons/src/model/user_model.dar.dart';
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
  List<UserModel> userList = [];

  UserModel? user;

  /* AddressModel addressModel = AddressModel(
      street: 'street',
      suite: 'suite',
      city: 'city',
      zipcode: 'zipcode');

  UserModel user => UserModel(
      id: 1, name: 'name',
      username: 'username',
      email: 'email',
      address: addressModel,
      phone: 'phone',
      website: 'website',
      company: companyModel);
  CompanyModel companyModel = CompanyModel(
  name: 'name',
  catchPhrase: 'catchPhrase',
  bs: 'bs');*/

  @override
  void initState() {
    getUserNew();
    getUserList();
    super.initState();
  }

  void _incrementCounter() {
    setState(() {});
  }

  Future<void> getUserNew() async {
    try {
      final url = Uri.https('jsonplaceholder.typicode.com', '/users/1');
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final decodedResponse =
            jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
        setState(() {
          user = UserModel.fromJson(decodedResponse);
          print(user?.company.name);
        });
      } else {
        debugPrint('Request failed with status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    }
  }

  Future<void> getUserList() async {
    try {
      final url = Uri.https('jsonplaceholder.typicode.com', '/users');
      final response = await client.get(url);

      if (response.statusCode == 200) {
        final responseList =
            jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
        print('Our Response List: $responseList');
        final usersList = responseList
            .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
            .toList();

        setState(() {
          userList = usersList;
          // userList can be assigned to a state variable here
        });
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

            children: [Text('Name:'), Text(user?.name ?? '')],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Username:'), Text(user?.username ?? '')],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Email:'), Text(user?.email ?? '')],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('Phone Number:'), Text(user?.phone ?? '')],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [Text('CompanyName:'), Text(user?.company.name ?? '')],
          ),

          Expanded(
            child: ListView(
              children: userList.map((user) {
                return ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(12),),
                  ),
                  title: Text(user.name),
                  subtitle: Text(user.email),
                );
              }).toList(),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          getUserNew();
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}

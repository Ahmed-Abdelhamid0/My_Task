
import 'package:flavor_mock_ex/model.dart';
import 'package:flavor_mock_ex/service.dart';
import 'package:flutter/material.dart';

import 'flavors.dart';

class UserList extends StatefulWidget {

  const UserList();

  @override
  _UserListState createState() => _UserListState();
}

class _UserListState extends State<UserList> {
  late Future<List<Model>> users;

  @override
  void initState() {
    super.initState();
    users = getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Users (${ENVs.isMockDev})')),
      body: FutureBuilder<List<Model>>(
        future: users,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No users found.'));
          }

          final userList = snapshot.data!;
          return ListView.builder(
            itemCount: userList.length,
            itemBuilder: (context, index) {
              final user = userList[index];
              return ListTile(
                title: Text(user.title),
                subtitle: Text(user.category),
              );
            },
          );
        },
      ),
    );
  }
}
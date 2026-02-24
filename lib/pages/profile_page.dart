import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/pages/order_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          // profile image
          Padding(
            padding: EdgeInsets.only(top: 26, bottom: 16),
            child: CircleAvatar(
              radius: 62,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: CircleAvatar(
                radius: 60,
                foregroundImage: NetworkImage(
                  "https://t4.ftcdn.net/jpg/06/08/55/73/240_F_608557356_ELcD2pwQO9pduTRL30umabzgJoQn5fnd.jpg",
                ),
              ),
            ),
          ),

          // profile name
          Center(
            child: Text(
              "John Doe",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),

          // profile email
          Center(
            child: Text(
              "john.doe@example.com",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),

          //
          SizedBox(height: 26),
          ListTile(
            title: Text("My Orders"),
            leading: Icon(Icons.shopping_bag_outlined),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => OrderPage()),
              );
            },
          ),
          ListTile(
            title: Text("About Us"),
            leading: Icon(Icons.info_outline),
            onTap: () {},
          ),
          ListTile(
            title: Text("Logout"),
            leading: Icon(Icons.logout_outlined),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

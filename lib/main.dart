import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MyHomePage());
  }
}

class MyHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Midterm-Activity'),
        backgroundColor: Colors.amber,
        actions: [
          Tooltip(
            message: 'Search',
            child: IconButton(icon: Icon(Icons.search), onPressed: () {}),
          ),
          Tooltip(
            message: 'Notifications',
            child: IconButton(
              icon: Icon(Icons.notifications),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Ako si Jemuel', style: TextStyle(color: Colors.blue)),
            SizedBox(height: 20),
            Image.network(
              'https://scontent.fmnl8-6.fna.fbcdn.net/v/t39.30808-6/471164965_1831888344220025_3190610127791152683_n.jpg?_nc_cat=100&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeG8HbqsmZNB_sAySrN45Q04ReV6X3OTDyFF5Xpfc5MPIRBPdw4sgL1AP3t3D89tqH6DIBKAIIa7kk8I_cheBem4&_nc_ohc=hNanAg4Z2bUQ7kNvwGhwfUe&_nc_oc=AdlEcADumkmWvXpZjxV0AJcGAPIRPCopOQgrC4tjptDjVlzAV0hFumlzvs7om4Xvbso&_nc_zt=23&_nc_ht=scontent.fmnl8-6.fna&_nc_gid=kbRMfp7BzTgnV9Bmm3kfww&oh=00_AfVmjSQD6IHW3qUJVHpwNQ_Qfnj3Gd1mea2gttotKm7NKA&oe=68BB1EE3',
              height: 200,
              width: 200,
              fit: BoxFit.cover,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.edit),
                  label: Text('Edit'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.delete),
                  label: Text('Delete'),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.amber,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Tooltip(
              message: 'Profile',
              child: IconButton(
                icon: Image.asset('assets/profile.jpg', width: 25, height: 25),
                onPressed: () {},
              ),
            ),
            Tooltip(
              message: 'Settings',
              child: IconButton(
                icon: Image.asset('assets/setting.png', width: 25, height: 25),
                onPressed: () {},
              ),
            ),
            SizedBox(width: 20),
            Tooltip(
              message: 'Home',
              child: IconButton(
                icon: Image.asset('assets/homes.png', width: 25, height: 25),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}

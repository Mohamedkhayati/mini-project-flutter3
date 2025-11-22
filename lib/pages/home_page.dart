import 'package:flutter/material.dart';
import 'player_list_page.dart';
import 'teams_list_page.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Football Assistant")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              child: Text("Players"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => PlayerListPage()),
                );
              },
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text("Teams"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => TeamsListPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

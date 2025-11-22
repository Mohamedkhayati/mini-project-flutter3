import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddTeamPage extends StatefulWidget {
  final VoidCallback onTeamAdded;
  AddTeamPage({required this.onTeamAdded});

  @override
  _AddTeamPageState createState() => _AddTeamPageState();
}

class _AddTeamPageState extends State<AddTeamPage> {
  final nameController = TextEditingController();
  bool error = false;
  bool success = false;

  void addTeam() async {
    if (nameController.text.isEmpty) return;
    var api = ApiService();
    bool ok = await api.addTeam(nameController.text);
    setState(() {
      success = ok;
      error = !ok;
    });
    if (ok) {
      widget.onTeamAdded();
      Navigator.pop(context); // back to list
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Team")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Team Name'),
            ),
            SizedBox(height: 16),
            ElevatedButton(onPressed: addTeam, child: Text("Save")),
            if (error)
              Text("Error adding team.", style: TextStyle(color: Colors.red)),
            if (success)
              Text("Team added!", style: TextStyle(color: Colors.green)),
          ],
        ),
      ),
    );
  }
}

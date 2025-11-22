import 'package:flutter/material.dart';
import '../services/api_service.dart';

class AddPlayerPage extends StatefulWidget {
  final VoidCallback onPlayerAdded;
  AddPlayerPage({required this.onPlayerAdded});

  @override
  _AddPlayerPageState createState() => _AddPlayerPageState();
}

class _AddPlayerPageState extends State<AddPlayerPage> {
  final nameController = TextEditingController();
  final positionController = TextEditingController();
  List teams = [];
  int? selectedTeamId;
  bool error = false;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadTeams();
  }

  void loadTeams() async {
    var api = ApiService();
    var loaded = await api.getTeams();
    setState(() {
      teams = loaded;
      if (teams.isNotEmpty && selectedTeamId == null) {
        selectedTeamId = teams[0]['id'];
      }
      loading = false;
    });
  }

  void addPlayer() async {
    if (nameController.text.isEmpty || positionController.text.isEmpty || selectedTeamId == null) return;
    var api = ApiService();
    bool ok = await api.addPlayer(nameController.text, positionController.text, selectedTeamId!);
    setState(() {
      error = !ok;
    });
    if (ok) {
      widget.onPlayerAdded();
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Scaffold(appBar: AppBar(title: Text("Add Player")), body: Center(child: CircularProgressIndicator()));
    }
    return Scaffold(
      appBar: AppBar(title: Text("Add Player")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: 'Player Name'),
            ),
            TextField(
              controller: positionController,
              decoration: InputDecoration(labelText: 'Position'),
            ),
            DropdownButton<int>(
              isExpanded: true,
              value: selectedTeamId,
              items: teams
                  .map<DropdownMenuItem<int>>((t) =>
                  DropdownMenuItem<int>(
                    value: t['id'],
                    child: Text(t['name']),
                  ),
              )
                  .toList(),
              onChanged: (v) => setState(() => selectedTeamId = v),
              hint: Text("Select a Team"),
            ),
            SizedBox(height: 8),
            ElevatedButton(onPressed: addPlayer, child: Text("Save")),
            if (error)
              Text("Error adding player.", style: TextStyle(color: Colors.red)),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TeamsListPage extends StatefulWidget {
  @override
  _TeamsListPageState createState() => _TeamsListPageState();
}

class _TeamsListPageState extends State<TeamsListPage> {
  List teams = [];
  bool loading = false;
  final nameController = TextEditingController();
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadTeams();
  }

  void loadTeams() async {
    setState(() { loading = true; });
    var api = ApiService();
    var loaded = await api.getTeams();
    setState(() {
      teams = loaded;
      loading = false;
      errorMessage = '';
    });
  }

  void addTeam() async {
    if (nameController.text.isEmpty) return;
    setState(() { loading = true; errorMessage = ''; });
    var api = ApiService();
    bool ok = await api.addTeam(nameController.text.trim());
    if (!ok) {
      setState(() { errorMessage = "Error adding team!"; });
    } else {
      nameController.clear();
      loadTeams();
    }
    setState(() { loading = false; });
  }

  void deleteTeam(int id) async {
    var api = ApiService();
    bool ok = await api.deleteTeam(id);
    if (ok) loadTeams();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Teams")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: nameController,
                    decoration: InputDecoration(labelText: 'Team Name'),
                  ),
                ),
                ElevatedButton(onPressed: loading ? null : addTeam, child: Text("Add")),
              ],
            ),
          ),
          if (errorMessage.isNotEmpty)
            Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(errorMessage, style: TextStyle(color: Colors.red)),
            ),
          Expanded(
            child: loading
                ? Center(child: CircularProgressIndicator())
                : teams.isEmpty
                ? Center(child: Text("No teams found."))
                : ListView.builder(
              itemCount: teams.length,
              itemBuilder: (ctx, i) => ListTile(
                title: Text(teams[i]['name']),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => deleteTeam(teams[i]['id']),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

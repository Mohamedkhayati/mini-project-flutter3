import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PlayerListPage extends StatefulWidget {
  @override
  _PlayerListPageState createState() => _PlayerListPageState();
}

class _PlayerListPageState extends State<PlayerListPage> {
  List players = [];
  List teams = [];
  bool loading = false;
  final nameController = TextEditingController();
  final positionController = TextEditingController();
  int? selectedTeamId;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    setState(() { loading = true; });
    var api = ApiService();
    var loadedPlayers = await api.getPlayers();
    var loadedTeams = await api.getTeams();
    setState(() {
      players = loadedPlayers;
      teams = loadedTeams;
      if (teams.isNotEmpty && selectedTeamId == null) {
        selectedTeamId = teams[0]['id'];
      }
      loading = false;
      errorMessage = '';
    });
  }

  void addPlayer() async {
    if (nameController.text.isEmpty || positionController.text.isEmpty || selectedTeamId == null) return;
    setState(() { loading = true; errorMessage = ''; });
    var api = ApiService();
    bool ok = await api.addPlayer(
      nameController.text.trim(),
      positionController.text.trim(),
      selectedTeamId!,
    );
    if (!ok) {
      setState(() { errorMessage = "Error adding player!"; loading = false; });
    } else {
      nameController.clear();
      positionController.clear();
      loadData();
    }
  }

  void deletePlayer(int id) async {
    var api = ApiService();
    bool ok = await api.deletePlayer(id);
    if (ok) loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Players")),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(8),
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
                ElevatedButton(onPressed: loading ? null : addPlayer, child: Text("Add Player")),
                if (errorMessage.isNotEmpty)
                  Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(errorMessage, style: TextStyle(color: Colors.red)),
                  ),
              ],
            ),
          ),
          Expanded(
            child: loading
                ? Center(child: CircularProgressIndicator())
                : players.isEmpty
                ? Center(child: Text("No players found."))
                : ListView.builder(
              itemCount: players.length,
              itemBuilder: (ctx, i) => ListTile(
                title: Text(players[i]['name']),
                subtitle: Text('${players[i]['position']} - Team: ${players[i]['team'] != null ? players[i]['team']['name'] : 'Unknown'}'),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => deletePlayer(players[i]['id']),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

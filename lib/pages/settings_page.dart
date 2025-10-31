import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';


class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen:false);
    return Padding(padding: EdgeInsets.all(12), child: Column(children: [ Row(children: [ Expanded(child: Text('Settings', style: Theme.of(context).textTheme.headlineSmall)),]), SizedBox(height:12), ListTile(title: Text('Profile'), subtitle: Text('View and edit profile (coming soon)')), ListTile(title: Text('Logout'), leading: Icon(Icons.logout), onTap: () async { await auth.signOut(); }) ]));
  }
}
import 'package:flutter/material.dart';

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
       backgroundColor: const Color.fromARGB(255, 102, 96, 96),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          
          Container(
            padding: EdgeInsets.fromLTRB(16, 50, 16, 16),
            child: Row(
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/thumb/7/7e/Gmail_icon_%282020%29.svg/512px-Gmail_icon_%282020%29.svg.png",
                  width: 32,
                ),
                SizedBox(width: 12),
                Text(
                  "Gmail",
                 style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white, )
                ),
              ],
            ),
          ),
          Divider(color: Colors.white54),

          _item(Icons.inbox, "Pincipale", trailing: "99+"),
          _item(Icons.notification_add, "Notification"),

           Divider(color: Colors.white54),

          _item(Icons.favorite, "Favoris"),
          _item(Icons.hourglass_empty, "En attente"),
          _item(Icons.label_important, "Important", trailing: "64"),
          _item(Icons.send, "Envoyés"),
          _item(Icons.schedule_send, "Envois programmes"),
          _item(Icons.outbox, "Boîte d'envoi"),
          _item(Icons.insert_drive_file, "Brouillons"),
          _item(Icons.all_inbox, "Tous les messages"),
          _item(Icons.error_outline, "Spam"),
          _item(Icons.delete, "Corbeille"),

           Divider(color: Colors.white54),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              "LIBELLES",
              style: TextStyle(color: const Color.fromARGB(255, 248, 248, 248), fontSize: 13),
            ),
          ),

          _item(Icons.calendar_today, "Notes"),

           Divider(color: Colors.white54),

          _item(Icons.contacts, "Créer"),

           Divider(color: Colors.white54),

          _item(Icons.settings, "Paramètres"),
          _item(Icons.feedback_outlined, "Votre avis"),
          _item(Icons.help_outline, "Aide"),
        ],
      ),
    );
  }

  Widget _item(IconData icon, String title, {String? trailing, String? badge}) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),  // icônes blanches
      title: Text(
        title,
        style: TextStyle(color: Colors.white),   // texte blanc
      ),
      trailing: badge != null
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 158, 177, 192),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                badge,
                style: TextStyle(color: Colors.blue, fontSize: 12),
              ),
            )
          : trailing != null
              ? Text(
                  trailing,
                  style: TextStyle(
                    color: Colors.white,  // trailing en blanc aussi
                    fontSize: 12,
                  ),
                )
              : null,
      onTap: () {},
    );
  }
}

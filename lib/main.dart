import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      // Permet de changer les couleurs et styles de l’app
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),//c'est la couleur principale de l'application
      ),
      home: const MyHomePage(title: 'Accueil Gmail'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // Drawer de mon Gmail
      drawer: Drawer(
        // Une ListView permet de défiler les éléments
        child: ListView(
          padding: EdgeInsets.zero, //permet de supprimer le padding par défaut
          children: [

            // -------- SECTION "BOITES" ----------
            const Padding( // Ajoute de l’espace autour du texte
              padding: EdgeInsets.all(16),
              child: Text(
                "Boîtes",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // Élément : Réception
            ListTile(
              leading: const Icon(Icons.inbox, color: Colors.blue), // l'icon à l'extreme gauche
              title: const Text("Réception"), //Titre de l'élémént à gauche
              trailing: const Text("207"), // l'ecrirture à droite
              onTap: () {}, // Action quand on appuie mais ici rien
            ),

            // Élément : VIP
            ListTile(
              leading: const Icon(Icons.star, color: Colors.yellow),
              title: const Text("VIP"),
              onTap: () {},
            ),

            // Élément : Non lus
            ListTile(
              leading: const Icon(Icons.mark_email_unread, color: Colors.blue),
              title: const Text("Non lus"),
              trailing: const Text("2052"),
              onTap: () {},
            ),

            const SizedBox(height: 20),

            // -------- SECTION "GMAIL" ----------
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "Gmail",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            ListTile(
              leading: const Icon(Icons.note, color: Colors.blue),
              title: const Text("Brouillons"),
              trailing: const Text("5"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.send, color: Colors.blue),
              title: const Text("Envoyés"),
              trailing: const Text("1"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.error, color: Colors.blue),
              title: const Text("Indésirables"),
              trailing: const Text("1"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.delete, color: Colors.blue),
              title: const Text("Corbeille"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.all_inbox, color: Colors.blue),
              title: const Text("Tous les e-mails"),
              trailing: const Text("2052"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.folder, color: Colors.grey),
              title: const Text("[Gmail]"),
              onTap: () {},
            ),

            ListTile(
              leading: const Icon(Icons.folder_copy, color: Colors.blue),
              title: const Text("Notes"),
              onTap: () {},
            ),
          ],
        ),
      ),

      // ----------- APPBAR ----------
      appBar: AppBar(
        title: Text(widget.title), // Affiche le titre transmis par MyHomePage
      ),

      // ----------- BODY PAR DÉFAUT ----------
      body: const Center(
        child: Text("Bienvenue dans votre Gmail !"),
      ),
    );
  }
}

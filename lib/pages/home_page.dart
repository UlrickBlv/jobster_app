import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/application.dart';
import '../models/candidatures.dart'; // contient l’enum StatutCandidature + getCouleurStatut
import 'add_application_page.dart';
import 'edit_application_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Box<Application> _applicationBox;

  @override
  void initState() {
    super.initState();
    _applicationBox = Hive.box<Application>('applications');
  }

  @override
  Widget build(BuildContext context) {
    final applications = _applicationBox.values.toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes candidatures')),
      body: applications.isEmpty
          ? const Center(child: Text('Aucune candidature pour le moment'))
          : ListView.builder(
              itemCount: applications.length,
              itemBuilder: (context, index) {
                final app = applications[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    title: Text(app.poste),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('${app.entreprise} • ${app.lieu}'),
                        const SizedBox(height: 4),
                        Text(
                          'Statut : ${app.statut.toString().split('.').last}',
                          style: TextStyle(
                            color: getCouleurStatut(app.statut),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.indigo),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => EditApplicationPage(application: app),
                              ),
                            );
                            if (result == true) {
                              setState(() {});
                            }
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            app.delete();
                            setState(() {});
                          },
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditApplicationPage(application: app),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AddApplicationPage()),
          );
          if (result != null && result is Application) {
            _applicationBox.add(result);
            setState(() {});
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
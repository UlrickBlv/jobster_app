import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

import '../models/application.dart';
import '../models/candidatures.dart';

class AddApplicationPage extends StatefulWidget {
  const AddApplicationPage({super.key});

  @override
  State<AddApplicationPage> createState() => _AddApplicationPageState();
}

class _AddApplicationPageState extends State<AddApplicationPage> {
  final _entrepriseController = TextEditingController();
  final _posteController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  StatutCandidature _selectedStatut = StatutCandidature.enAttente;

  List<Map<String, dynamic>> _departements = [];
  String? _selectedDepartement;

  @override
  void initState() {
    super.initState();
    loadDepartements().then((data) {
      setState(() {
        _departements = data;
      });
    });
  }

  Future<List<Map<String, dynamic>>> loadDepartements() async {
    final data = await rootBundle.loadString('assets/departements.json');
    return List<Map<String, dynamic>>.from(jsonDecode(data));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle candidature')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _posteController,
              decoration: const InputDecoration(labelText: 'Poste'),
            ),
            TextField(
              controller: _entrepriseController,
              decoration: const InputDecoration(labelText: 'Entreprise'),
            ),
            DropdownButtonFormField<String>(
              value: _selectedDepartement,
              decoration: const InputDecoration(labelText: 'Département'),
              items: _departements.map((dep) {
                return DropdownMenuItem<String>(
                  value: dep['dep_name'],
                  child: Text(dep['dep_name']),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedDepartement = value;
                });
              },
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text("Date : "),
                Text('${_selectedDate.toLocal()}'.split(' ')[0]),
                TextButton(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _selectedDate,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) {
                      setState(() {
                        _selectedDate = picked;
                      });
                    }
                  },
                  child: const Text("Choisir"),
                ),
              ],
            ),
            const SizedBox(height: 12),
            DropdownButton<StatutCandidature>(
              value: _selectedStatut,
              onChanged: (newValue) {
                setState(() {
                  _selectedStatut = newValue!;
                });
              },
              items: StatutCandidature.values.map((statut) {
                return DropdownMenuItem(
                  value: statut,
                  child: Text(statut.toString().split('.').last),
                );
              }).toList(),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                final newApp = Application(
                  entreprise: _entrepriseController.text,
                  poste: _posteController.text,
                  lieu: _selectedDepartement ?? '',
                  date: _selectedDate,
                  statut: _selectedStatut,
                );
                Navigator.pop(context, newApp);
              },
              child: const Text('Ajouter'),
            ),
          ],
        ),
      ),
    );
  }
}
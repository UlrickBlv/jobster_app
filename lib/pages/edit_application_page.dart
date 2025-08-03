import 'package:flutter/material.dart';
import '../models/application.dart';
import '../models/candidatures.dart';

class EditApplicationPage extends StatefulWidget {
  final Application application;

  const EditApplicationPage({super.key, required this.application});

  @override
  State<EditApplicationPage> createState() => _EditApplicationPageState();
}

class _EditApplicationPageState extends State<EditApplicationPage> {
  late TextEditingController _entrepriseController;
  late TextEditingController _posteController;
  late TextEditingController _lieuController;
  late DateTime _selectedDate;
  late StatutCandidature _selectedStatut;

  @override
  void initState() {
    super.initState();
    _entrepriseController = TextEditingController(text: widget.application.entreprise);
    _posteController = TextEditingController(text: widget.application.poste);
    _lieuController = TextEditingController(text: widget.application.lieu);
    _selectedDate = widget.application.date;
    _selectedStatut = widget.application.statut;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Modifier la candidature')),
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
            TextField(
              controller: _lieuController,
              decoration: const InputDecoration(labelText: 'Lieu'),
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
                  child: const Text("Modifier"),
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
                widget.application.entreprise = _entrepriseController.text;
                widget.application.poste = _posteController.text;
                widget.application.lieu = _lieuController.text;
                widget.application.date = _selectedDate;
                widget.application.statut = _selectedStatut;
                widget.application.save(); // Hive update
                Navigator.pop(context, true);
              },
              child: const Text('Enregistrer'),
            ),
          ],
        ),
      ),
    );
  }
}
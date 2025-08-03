import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'candidatures.g.dart';

@HiveType(typeId: 1)
enum StatutCandidature {
  @HiveField(0)
  enAttente,
  @HiveField(1)
  entretien,
  @HiveField(2)
  acceptee,
  @HiveField(3)
  refusee,
}

Color getCouleurStatut(StatutCandidature statut) {
  switch (statut) {
    case StatutCandidature.enAttente:
      return Colors.grey;
    case StatutCandidature.entretien:
      return Colors.orange;
    case StatutCandidature.acceptee:
      return Colors.green;
    case StatutCandidature.refusee:
      return Colors.red;
  }
}
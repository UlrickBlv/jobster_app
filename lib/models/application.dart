import 'package:hive/hive.dart';
import 'candidatures.dart';

part 'application.g.dart';

@HiveType(typeId: 0)
class Application extends HiveObject {
  @HiveField(0)
  String entreprise;

  @HiveField(1)
  String poste;

  @HiveField(2)
  String lieu;

  @HiveField(3)
  DateTime date;

  @HiveField(4)
  StatutCandidature statut;

  Application({
    required this.entreprise,
    required this.poste,
    required this.lieu,
    required this.date,
    this.statut = StatutCandidature.enAttente,
  });
}
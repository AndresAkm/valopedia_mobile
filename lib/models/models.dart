import 'package:flutter/foundation.dart';

enum AgentRole {
  duelista('Duelista'),
  controlador('Controlador'),
  iniciador('Iniciador'),
  centinela('Centinela');

  const AgentRole(this.label);

  final String label;
}

enum WeaponCategory {
  pistolas('Pistolas'),
  subfusiles('Subfusiles'),
  escopetas('Escopetas'),
  rifles('Rifles'),
  francotiradores('Francotiradores'),
  pesadas('Pesadas');

  const WeaponCategory(this.label);

  final String label;
}

String slugify(String value) =>
    value.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');

@immutable
class Ability {
  const Ability(this.name, this.description);

  final String name;
  final String description;
}

@immutable
class Agent {
  const Agent({
    required this.name,
    required this.role,
    required this.origin,
    required this.signature,
    required this.lore,
    required this.quote,
    required this.abilities,
  });

  final String name;
  final AgentRole role;
  final String origin;
  final String signature;
  final String lore;
  final String quote;
  final List<Ability> abilities;

  String get asset => 'assets/agents/${slugify(name)}.webp';

  String get initials {
    final letters = name.replaceAll(RegExp(r'[^A-Za-z]'), '');
    return letters.substring(0, letters.length >= 2 ? 2 : letters.length).toUpperCase();
  }
}

@immutable
class GameMap {
  const GameMap({
    required this.name,
    required this.location,
    required this.sites,
    required this.note,
    required this.description,
    required this.image,
  });

  final String name;
  final String location;
  final List<String> sites;
  final String note;
  final String description;
  final String image;
}

@immutable
class WeaponDamage {
  const WeaponDamage({required this.head, required this.body, required this.legs});

  final int head;
  final int body;
  final int legs;

  int forPart(BodyPart part) => switch (part) {
    BodyPart.head => head,
    BodyPart.body => body,
    BodyPart.legs => legs,
  };
}

enum BodyPart {
  head('Cabeza'),
  body('Cuerpo'),
  legs('Pies');

  const BodyPart(this.label);

  final String label;
}

@immutable
class WeaponStats {
  const WeaponStats({
    required this.fireRate,
    required this.penetration,
    required this.magazine,
  });

  final double fireRate;
  final int penetration;
  final int magazine;
}

@immutable
class Weapon {
  const Weapon({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.description,
    required this.image,
    required this.damage,
    required this.stats,
  });

  final String id;
  final String name;
  final WeaponCategory category;
  final int price;
  final String description;
  final String image;
  final WeaponDamage damage;
  final WeaponStats stats;

  String get priceLabel => price == 0 ? 'Gratis' : '$price cr.';
}

@immutable
class RankTier {
  const RankTier({
    required this.name,
    required this.subtiers,
    required this.note,
    required this.icon,
  });

  final String name;
  final int subtiers;
  final String note;
  final String icon;
}

@immutable
class RankRegion {
  const RankRegion({
    required this.id,
    required this.label,
    required this.values,
  });

  final String id;
  final String label;
  final Map<String, double> values;
}

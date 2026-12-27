import '../domain/character.dart';

Character characterFromJson(Map<String, dynamic> j) => Character(
      id: j['id'] as int,
      name: j['name'] as String,
      status: j['status'] as String,
      species: j['species'] as String,
      gender: j['gender'] as String,
      origin: j['origin']['name'] as String,
      location: j['location']['name'] as String,
      image: j['image'] as String,
    );

Map<String, dynamic> characterToJson(Character c) => {
      'id': c.id,
      'name': c.name,
      'status': c.status,
      'species': c.species,
      'gender': c.gender,
      'origin': {'name': c.origin},
      'location': {'name': c.location},
      'image': c.image,
    };

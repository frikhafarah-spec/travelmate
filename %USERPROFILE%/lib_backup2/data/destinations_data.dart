import '../models/category.dart';
import '../models/destination.dart';

List<Destination> buildSampleDestinations() => [
      Destination(
        id: '1',
        name: 'Tunis',
        country: 'Tunisie',
        category: Category.ville,
        description:
            'La capitale tunisienne, entre médina classée à l\'UNESCO, souks colorés et musée du Bardo.',
        imagePath: 'assets/images/tunis.jpg',
        latitude: 36.8065,
        longitude: 10.1815,
        rating: 4.5,
      ),
      Destination(
        id: '2',
        name: 'Djerba',
        country: 'Tunisie',
        category: Category.plage,
        description:
            'Île aux plages de sable fin, villages blancs et marchés artisanaux, idéale pour se détendre.',
        imagePath: 'assets/images/djerba.jpg',
        latitude: 33.8076,
        longitude: 10.8451,
        rating: 4.7,
      ),
      Destination(
        id: '3',
        name: 'Tozeur',
        country: 'Tunisie',
        category: Category.desert,
        description:
            'Porte du Sahara, célèbre pour ses palmeraies, son architecture en briques et ses excursions en 4x4.',
        imagePath: 'assets/images/tozeur.jpg',
        latitude: 33.9197,
        longitude: 8.1335,
        rating: 4.4,
      ),
      Destination(
        id: '4',
        name: 'Sidi Bou Saïd',
        country: 'Tunisie',
        category: Category.culture,
        description:
            'Village bleu et blanc perché au-dessus de la mer, connu pour ses ruelles et ses cafés.',
        imagePath: 'assets/images/sidibousaid.jpg',
        latitude: 36.8702,
        longitude: 10.3417,
        rating: 4.8,
      ),
      Destination(
        id: '5',
        name: 'Paris',
        country: 'France',
        category: Category.ville,
        description:
            'La ville lumière : tour Eiffel, musées, quartiers pittoresques et gastronomie.',
        imagePath: 'assets/images/paris.jpg',
        latitude: 48.8566,
        longitude: 2.3522,
        rating: 4.6,
      ),
      Destination(
        id: '6',
        name: 'Istanbul',
        country: 'Turquie',
        category: Category.culture,
        description:
            'Ville à cheval sur deux continents, avec Sainte-Sophie, le Grand Bazar et les rives du Bosphore.',
        imagePath: 'assets/images/istanbul.jpg',
        latitude: 41.0082,
        longitude: 28.9784,
        rating: 4.7,
      ),
    ];
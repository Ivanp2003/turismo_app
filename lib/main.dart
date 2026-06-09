import 'package:flutter/material.dart';

//Clase que representa un lugar turístico
class TouristPlace {
  final String name;
  final String location;
  final String description;
  final String image;
  final int favorites;

  TouristPlace({
    required this.name,
    required this.location,
    required this.description,
    required this.image,
    required this.favorites,
  });
}

//Lista de lugares turísticos
final List<TouristPlace> places = [
  TouristPlace(
  name: 'Ciudad Mitad del Mundo',
  location: 'Quito, Pichincha',
  favorites: 128,
  image: 'images/mitadDelMundo.jpg',
  description:
      'Ubicada al norte de Quito, la Ciudad Mitad del Mundo marca la línea ecuatorial. Los visitantes pueden recorrer museos interactivos, conocer experimentos relacionados con la gravedad y aprender sobre la diversidad cultural ecuatoriana. Es uno de los destinos más emblemáticos del país.',
),
  TouristPlace(
  name: 'Laguna del Quilotoa',
  location: 'Cotopaxi',
  favorites: 94,
  image: 'images/quilotoa.jpeg',
  description:
      'La laguna del Quilotoa se encuentra dentro del cráter de un volcán extinguido. Sus aguas de color turquesa y los senderos alrededor del borde del cráter ofrecen algunos de los paisajes más impresionantes de la Sierra ecuatoriana.',
),
  TouristPlace(
  name: 'Baños de Agua Santa',
  location: 'Tungurahua',
  favorites: 176,
  image: 'images/baños.jpg',
  description:
      'Conocida como la capital de la aventura del Ecuador, Baños ofrece cascadas, puentes colgantes, deportes extremos y aguas termales. Además, es la puerta de entrada hacia la Amazonía ecuatoriana.',
),
  TouristPlace(
  name: 'Parque Nacional Cajas',
  location: 'Azuay',
  favorites: 82,
  image: 'images/parqueCajas.jpeg',
  description:
      'Este parque alberga cientos de lagunas glaciares rodeadas de páramos andinos. Es ideal para senderismo, observación de aves y fotografía de paisajes naturales únicos del sur del Ecuador.',
),
  TouristPlace(
  name: 'Islas Galápagos',
  location: 'Galápagos',
  favorites: 245,
  image: 'images/galapagos.jpg',
  description:
      'Reconocidas mundialmente por su biodiversidad única, las Islas Galápagos inspiraron la teoría de la evolución de Darwin. Tortugas gigantes, iguanas marinas y paisajes volcánicos atraen visitantes de todo el planeta.',
),
  TouristPlace(
  name: 'Montañita',
  location: 'Santa Elena',
  favorites: 133,
  image: 'images/montañita.jpg',
  description:
      'Uno de los destinos costeros más populares del Ecuador. Sus playas son ideales para practicar surf y disfrutar de una vibrante vida nocturna con visitantes nacionales e internacionales.',
),
  TouristPlace(
  name: 'Malecón 2000',
  location: 'Guayaquil, Guayas',
  favorites: 157,
  image: 'images/malecon.jpg',
  description:
      'Ubicado junto al río Guayas, el Malecón 2000 combina áreas verdes, monumentos históricos, museos, restaurantes y espacios recreativos. Es uno de los principales atractivos urbanos del país.',
),
  TouristPlace(
  name: 'Parque Nacional Yasuní',
  location: 'Orellana',
  favorites: 191,
  image: 'images/yasuni.jpg',
  description:
      'Considerado uno de los lugares con mayor biodiversidad del mundo, el Yasuní protege miles de especies de flora y fauna amazónica. También es hogar de comunidades indígenas y pueblos en aislamiento voluntario.',
),
  TouristPlace(
  name: 'Nariz del Diablo',
  location: 'Alausí, Chimborazo',
  favorites: 88,
  image: 'images/narizDiablo.jpg',
  description:
      'Famosa por su impresionante ingeniería ferroviaria, la Nariz del Diablo desciende por una montaña mediante zigzags que permiten superar un desnivel pronunciado en los Andes ecuatorianos.',
),
  TouristPlace(
  name: 'Volcán Chimborazo',
  location: 'Chimborazo',
  favorites: 168,
  image: 'images/chimborazo.jpeg',
  description:
      'El Chimborazo es la montaña más alta del Ecuador. Debido al abultamiento ecuatorial de la Tierra, su cumbre es el punto más cercano al Sol desde el centro del planeta.',
),
];

void main() => runApp(const MyApp());

//Clase principal de la aplicación
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const String appTitle = 'Turismo del Ecuador';

    return MaterialApp(
      title: appTitle,
      home: Scaffold(
        appBar: AppBar(title: const Text(appTitle)),
        body: SingleChildScrollView(
          child: Column(
            children: places.map((place) {
              return TouristPlaceCard(place: place);
            }).toList(),
          ),
        ),
      ),
    );
  }
}

//Widget de la sección de imagen
class ImageSection extends StatelessWidget {
  const ImageSection({super.key, required this.image});

  final String image;

  @override
  Widget build(BuildContext context) {
    return Image.asset(image, width: 600, height: 240, fit: BoxFit.cover);
  }
}

//Widget de la sección de título
class TitleSection extends StatelessWidget {
  //Se modifica el widget para recibir el conteo de favoritos
   const TitleSection({
    super.key,
    required this.name,
    required this.location,
    required this.favorites,
  });

  final String name;
  final String location;
  final int favorites;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Text(location, style: TextStyle(color: Colors.grey[500])),
              ],
            ),
          ),
              FavoriteWidget(//Se pasa el conteo de favoritos al widget
            initialCount: favorites,
),        ],
      ),
    );
  }
}

//Widget de la sección de botones
class ButtonSection extends StatelessWidget {
  const ButtonSection({super.key});

  @override
  Widget build(BuildContext context) {
    final Color color = Theme.of(context).primaryColor;

    return SizedBox(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ButtonWithText(color: color, icon: Icons.call, label: 'CALL'),
          ButtonWithText(color: color, icon: Icons.near_me, label: 'ROUTE'),
          ButtonWithText(color: color, icon: Icons.share, label: 'SHARE'),
        ],
      ),
    );
  }
}

//Widget de los botones con texto
class ButtonWithText extends StatelessWidget {
  const ButtonWithText({
    super.key,
    required this.color,
    required this.icon,
    required this.label,
  });

  final Color color;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: color),
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: color,
            ),
          ),
        ),
      ],
    );
  }
}

//Widget de la sección de texto
class TextSection extends StatelessWidget {
  const TextSection({super.key, required this.description});

  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Text(description, softWrap: true),
    );
  }
}

//Widget de favoritos
class FavoriteWidget extends StatefulWidget {
  //Se modifica el widget para recibir el conteo inicial de favoritos
 final int initialCount;

  const FavoriteWidget({
    super.key,
    required this.initialCount,
  });

  @override
  State<FavoriteWidget> createState() => _FavoriteWidgetState();
}

//Estado del widget de favoritos
class _FavoriteWidgetState extends State<FavoriteWidget> {
  //Se agregan variables para manejar el estado de favoritos
  bool _isFavorited = false;
  int _favoriteCount = 0;

  @override
  void initState() {
    super.initState();
    _favoriteCount = widget.initialCount;
    _isFavorited = _favoriteCount > 0;
  }

  //Se modifica el método build para mostrar el conteo de favoritos y el estado del ícono
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(0),
          child: IconButton(
            padding: const EdgeInsets.all(0),
            alignment: Alignment.center,
            icon: (_isFavorited
                ? const Icon(Icons.star)
                : const Icon(Icons.star_border)),
            color: Colors.red[500],
            onPressed: _toggleFavorite,
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 8),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            '$_favoriteCount',
            style: const TextStyle(fontSize: 14),
          ),
        ),
      ],
    );
  }

  void _toggleFavorite() {
    setState(() {
      if (_isFavorited) {
        _favoriteCount -= 1;
        _isFavorited = false;
      } else {
        _favoriteCount += 1;
        _isFavorited = true;
      }
    });
  }

  // ···
}

//Tarjeta reutilizable para mostrar un lugar turístico
class TouristPlaceCard extends StatelessWidget {
  final TouristPlace place;

  const TouristPlaceCard({super.key, required this.place});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ImageSection(image: place.image),
        //Se pasa el conteo de favoritos al widget de la sección de título
        TitleSection(
          name: place.name,
          location: place.location,
          favorites: place.favorites,
),
        const ButtonSection(),
        TextSection(description: place.description),
        const Divider(thickness: 2),
      ],
    );
  }
}

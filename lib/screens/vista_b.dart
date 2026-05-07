import 'package:flutter/material.dart';
import 'package:pr08_dialogos_y_splash/models/city.dart';
import 'package:pr08_dialogos_y_splash/routing/routes.dart';

class VistaB extends StatefulWidget {
  const VistaB({super.key, required this.username});

  final String username;

  @override
  State<VistaB> createState() => _VistaBState();
}

class _VistaBState extends State<VistaB> {
  late List<City> cities;

  @override
  void initState() {
    super.initState();
    cities = City.loadTestCities();
  }

  Future<void> openDetail(City city) async {
    final deletedCityName = await Navigator.pushNamed(
      context,
      Routes.detail,
      arguments: city,
    );

    if (deletedCityName == null) {
      return;
    }

    setState(() {
      cities.removeWhere((city) => city.name == deletedCityName);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          '¡Hola ${widget.username}!',
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue,
        surfaceTintColor: Colors.transparent,
      ),
      body: ListView.builder(
        itemCount: cities.length,
        itemBuilder: (context, index) {
          final city = cities[index];

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: InkWell(
              onTap: () {
                openDetail(city);
              },
              child: Card(
                color: Colors.white,
                surfaceTintColor: Colors.white,
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                child: SizedBox(
                  height: 110,
                  child: Row(
                    children: [
                      Hero(
                        tag: city.name,
                        child: SizedBox(
                          width: 120,
                          height: 110,
                          child: Image.network(city.image, fit: BoxFit.cover),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                city.name,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                city.country,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                "Population: ${city.population}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter_dotenv/flutter_dotenv.dart';

// Esta clase se encarga de guardar y manejar las variables de entorno del proyecto.
// Básicamente aquí accedemos a los datos sensibles que no queremos poner directo en el código,
// como las llaves o credenciales (por ejemplo, la de la API de películas).

class Environment {

  // Aquí se guarda la clave que viene desde el archivo .env bajo el nombre "THE_MOVIEDB_KEY".
  // Esta clave es la que usa la app para poder conectarse a la API de The Movie DB
  // y así obtener toda la info de películas, actores, géneros, etc.
  // Si no encuentra la clave, solo mostrará el texto “No hay api key”.
  static String theMovieDbKey = dotenv.env['THE_MOVIEDB_KEY'] ?? 'No hay api key';
}

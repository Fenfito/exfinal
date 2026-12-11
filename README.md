# easy_movie

A new Flutter project.
2. Para que Favorites guarde los datos en un db se configura en app_database.dart, ahora esta con el nombre de easymovie.db pero se teien que cambiar

1. Para traer las peliculas entrar a movie_api.dart y cambiar la parte de

final String url =
      'https://movieapp-buckehh3b8d9b0b3.eastus-01.azurewebsites.net/api/movies';

por el que corresponde.

Para el icono de la app entrar a flaticon.com y buscamos algo similar a lo que piden, descargar el png y subirlo a Assets con el folder Icons y renombramos la imagen como Icon. Para cambiar el icono voy a "flutter launcher icons" y copio el primer texto de "Setup the config file" y lo pego en el terminal de visual.
Luego creara el archivo flutter_launcher_icons.yaml y le coloco la direccion en image_path:, grabo y hago el 2do paso que dan 2 textos por ejecutar.

para authentication usar BLOC FLUTTER y/o cubi inyectando blocprovider y llamamos con context.read<cubi.>

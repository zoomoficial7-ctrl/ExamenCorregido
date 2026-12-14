class Mensaje {
  final String texto;
  final bool esMio;

  Mensaje({required this.texto, required this.esMio});

}

List<Mensaje> mensajes = [
  Mensaje(texto: 'H', esMio: true),
  Mensaje(texto: 'O', esMio: false),
  Mensaje(texto: 'L', esMio: true),
  Mensaje(texto: 'A', esMio: false),
  Mensaje(texto: 'A', esMio: true),
  Mensaje(texto: 'D', esMio: false),


];
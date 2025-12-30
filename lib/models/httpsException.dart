class Httpsexception implements Exception {
  final String message;

  Httpsexception(this.message);

  @override
  String toString() {
    return message;
  }
}

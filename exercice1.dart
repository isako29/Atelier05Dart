void main() {
  try {
    // Tentative de division par zéro
    int resultat = 12 ~/ 0; // Division entière
    print("Résultat: $resultat");
  } catch (e) {
    // Capture de l'exception
    print("Division impossible");
  }
}
import 'dart:io';

// Classe d'exception personnalisée pour nombre négatif
class NombreNegatifException implements Exception {
  final double nombre;
  
  NombreNegatifException(this.nombre);
  
  @override
  String toString() {
    return "NombreNegatifException: Le nombre $nombre est négatif. "
           "Seuls les nombres positifs sont autorisés.";
  }
}

void main() {
  try {
    // Demande un nombre à l'utilisateur
    print("Veuillez saisir un nombre positif :");
    String input = stdin.readLineSync() ?? "";
    
    // Transformation du texte en nombre
    double nombre = double.parse(input);
    
    // Vérification si le nombre est négatif
    if (nombre < 0) {
      throw NombreNegatifException(nombre);
    }
    
    // Si le nombre est valide, affiche son carré
    double carre = nombre * nombre;
    print(" Le carré de $nombre est : $carre");
    
  } on FormatException {
    // Capture des erreurs de format
    print(" Erreur de format : Veuillez entrer un nombre valide.");
  } on NombreNegatifException catch (e) {
    // Capture de notre exception personnalisée
    print(" $e");
  } catch (e) {
    // Capture de toute autre exception
    print(" Une erreur inattendue s'est produite : $e");
  } finally {
    // Bloc exécuté dans tous les cas
    print("\n Fin du programme. Merci d'avoir participé !");
  }
}
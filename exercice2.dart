import 'dart:io';

void main() {
  try {
    // Demande à l'utilisateur de saisir son âge
    print("Veuillez saisir votre âge :");
    String input = stdin.readLineSync() ?? "";
    
    // Transformation du texte en nombre
    int age = int.parse(input);
    print("Vous avez $age ans.");
    
  } on FormatException catch (e) {
    // Capture spécifique de l'exception de format
    print("Erreur de format : Veuillez entrer un nombre valide.");
    print("Détail de l'erreur : $e");
  } catch (e) {
    // Capture de toute autre exception
    print("Une erreur inattendue s'est produite : $e");
  } finally {
    // Bloc exécuté dans tous les cas
    print("Fin d'opération");
  }
}
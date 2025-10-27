import 'dart:io';

// Classe d'exception personnalisée pour mot de passe court
class MotdepasseCourtException implements Exception {
  final String message;
  
  MotdepasseCourtException(this.message);
  
  @override
  String toString() {
    return "MotdepasseCourtException: $message";
  }
}

// Fonction modifiée pour lever l'exception personnalisée
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw MotdepasseCourtException(
        "Le mot de passe '$mp' ne contient que ${mp.length} caractères. "
        "Il doit en avoir au moins 6."
    );
  }
  print("✓ Mot de passe valide !");
}

void main() {
  // Test avec différents mots de passe
  List<String> motsDePasse = ["abc", "secret", "123456", "mdp"];
  
  for (var mdp in motsDePasse) {
    print("\nTest du mot de passe : '$mdp'");
    
    try {
      verifierMotdepasse(mdp);
    } on MotdepasseCourtException catch (e) {
      // Capture spécifique de notre exception personnalisée
      print(" ${e.message}");
    } catch (e) {
      // Capture de toute autre exception
      print("Erreur inattendue : $e");
    }
  }
  
  // Version avec saisie utilisateur
  print("\n" + "="*50);
  print("SAISIE UTILISATEUR");
  print("="*50);
  
  try {
    print("Veuillez saisir votre mot de passe :");
    String input = stdin.readLineSync() ?? "";
    verifierMotdepasse(input);
  } on MotdepasseCourtException catch (e) {
    print(" ${e.message}");
  }
}
// Fonction qui vérifie le mot de passe
void verifierMotdepasse(String mp) {
  if (mp.length < 6) {
    throw Exception("Le mot de passe doit contenir au moins 6 caractères.");
  }
  print("Mot de passe valide !");
}

void main() {
  // Test avec différents mots de passe
  List<String> motsDePasse = ["abc", "secret", "123456", "mdp"];
  
  for (var mdp in motsDePasse) {
    print("\nTest du mot de passe : '$mdp'");
    
    try {
      verifierMotdepasse(mdp);
    } on Exception catch (e) {
      // Capture de l'exception levée par la fonction
      print("Erreur : ${e.toString()}");
    } catch (e) {
      // Capture de toute autre exception
      print("Erreur inattendue : $e");
    }
  }
  
  // Version avec saisie utilisateur
  print("\n=== SAISIE UTILISATEUR ===");
  try {
    print("Veuillez saisir votre mot de passe :");
    String input = stdin.readLineSync() ?? "";
    verifierMotdepasse(input);
  } on Exception catch (e) {
    print("Erreur de validation : ${e.toString()}");
  }
}
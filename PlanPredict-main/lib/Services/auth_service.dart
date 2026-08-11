class UserProfile {
  final String name;
  final String email;

  UserProfile({required this.name, required this.email});
}

class AuthService {
  static final AuthService _instance = AuthService._internal();
  
  factory AuthService() {
    return _instance;
  }
  
  AuthService._internal();

  UserProfile? currentUser;

  void signup(String name, String email) {
    currentUser = UserProfile(name: name, email: email);
  }

  void login(String email) {
    // Si l'utilisateur a un compte mock, on simule qu'on retrouve son nom
    if (currentUser?.email != email) {
      currentUser = UserProfile(name: 'Utilisateur', email: email);
    }
  }

  void logout() {
    currentUser = null;
  }
}

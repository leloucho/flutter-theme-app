class UserData {
  static String? username;
  static String? password;

  static bool validate(String user, String pass) {
    return username == user && password == pass;
  }
}

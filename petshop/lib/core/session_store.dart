/// Keeps the auth token in memory while the app is running.
class SessionStore {
  String? token;

  bool get isLoggedIn => token != null && token!.isNotEmpty;
}

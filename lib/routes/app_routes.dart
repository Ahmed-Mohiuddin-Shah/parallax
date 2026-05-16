abstract final class AppRoutes {
  static const String quickPlay = '/quickplay';
  static const String collectionDefault = '/collection/music/artists';
  static const String marketplace = '/marketplace';
  static const String socialDefault = '/social/inbox';
  static const String settings = '/settings';
  static const String signIn = '/signin';
  static const String register = '/register';
  static const String vectr = '/vectr';
  static String vectrCar(String carId) => '/vectr/cars/$carId';
  static String vectrExpense(String expenseId) => '/vectr/expenses/$expenseId';
  static const String nowPlaying = '/now-playing';
  static const String miniPlayer = '/mini-player';
}

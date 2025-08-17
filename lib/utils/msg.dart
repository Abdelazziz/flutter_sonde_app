class Msg {
  Msg._();

  // Auth UI
  static const String welcomText = 'Welcome';
  static const String signInText = 'Sign In to continue';
  static const String login = 'Login';
  static const String register = 'Register';
  static const String forgotPassword = 'Forgot Password?';
  static const String isLoadingTxt = 'Loading...';
  static const String logOut = 'Logout';

  // Form labels
  static const String email = 'Email';
  static const String labelUserName = 'ID';
  static const String hintUserName = 'Enter your ID';
  static const String password = 'Password';
  static const String labelPassword = 'Enter your password';

  // Success messages
  static const String loginSuccess = 'Login Successful!';
  static const String registerSuccess = 'Registration Successful!';
  static const String successOperation = 'Operation Successful!';

  // Errors
  static const String weakPassword = 'Weak Password';
  static const String passwordserrorLength =
      'Password must be at least 6 characters';
  static const String passwordEmpty = 'Password is empty';
  static const String passwordNotMatch = 'Password do not Match';
  static const String userNameEmpty = 'ID is empty';
  static const String expectJsonObject = 'Expected a JSON object';
  static const String invalidCredentials = 'Login failed: Invalid credentials';
  static const String notFoundData = 'Data not found';
  static const String serverError =
      'Server error, please try again later or contact support';
  static const String dateIntervalError = 'Date end is bofore date start';
  static const String unauthorizedRoleError =
      'Vous n\'avais pas de privilege pour effectuer cette action';
  static const String sessionOut =
      'Votre session a expirer merci de reconnecter';

  // Token
  static const String tokenKey = 'token';
  static const String refreshTokenKey = 'refrshtoken';
  static const String parseTokenError = 'Failed to parse user from token:';
  static const String userTokenError = 'Failed to set user from token:';
  static const String invalidToken = 'Invalid JWT token';

  // App text
  static const String appInfoName = 'ITBridge';
  static const String closeText = 'Fermer';
  static const String searchText = 'Search Patients Data';
  static const String searchTexthint = 'Search by name of patient';
  static const String about = 'À propos';
  static const String appVersion = '1.2.0';
  static const String appVersionText = 'Version de l\'application :';
  static const String aboutUs = 'À propos de nous';
  static const String aboutUsText =
      'ITBridge est une société spécialisée dans le développement de solutions informatiques innovantes. \nNous mettons la technologie au service des entreprises pour améliorer leur efficacité et leur productivité.';
  static const String contact = 'Contact : \nwww.itbridge.dz';
  static const String copyright = '© 2025 ITBridge. Tous droits réservés.';
  static const String filterTextTitle = 'Appliquer un Filtre';
  static const String addDoctorText = 'Ajouter medecin';
  static const String doctorText = 'Medecin';
  static const String daysRemaining = 'Jours restants';
  static const String daysRemainingCut = 'Restant';
  static const String days = 'Jours';
  static const String history = 'Historique';
  static const String patientDataTitle = 'Ajouter dossier Patient';
  static const String patientDataUpdateTitle = 'Modifier dossier Patient';
  static const String updateText = 'Modifier medecin';
  static const String probeTitleText = 'Sonde Double J';
  static const String myProfileTitleText = 'Mon Profile';
}

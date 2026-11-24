import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'es', 'fr'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? esText = '',
    String? frText = '',
  }) =>
      [enText, esText, frText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Onboarding
  {
    'f9al2jiq': {
      'en': 'Fresh from local farms to your table',
      'es': 'La experiencia de comprar comida rápidamente',
      'fr': 'L’expérience d’acheter de la nourriture rapidement',
    },
    'q7mzy88d': {
      'en':
          'Shop seasonal produce, quality meats, and farm-made goods from growers nearby.',
      'es':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      'fr':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
    },
    '2egoby3b': {
      'en': 'Discover the best of the harvest',
      'es': 'Encuentre y obtenga su mejor comida',
      'fr': 'Trouvez et obtenez votre meilleure nourriture',
    },
    'neuxxcug': {
      'en':
          'Explore fresh-picked vegetables, orchard fruit, dairy, and pantry staples.',
      'es':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      'fr':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
    },
    'rijctza1': {
      'en': 'Support the farmers who grow your food',
      'es': 'El mensajero de Foodie envía con amor.',
      'fr': 'Courrier gourmand envoyé avec amour',
    },
    '5cdcpcqz': {
      'en':
          'Order directly from trusted farms and enjoy a fresher, more local harvest.',
      'es':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
      'fr':
          'Urna amet, suspendisse ullamcorper ac elit diam facilisis cursus vestibulum.',
    },
    '2044raxp': {
      'en': 'Create Account',
      'es': 'Crear una cuenta',
      'fr': 'Créer un compte',
    },
    'kvk96b9a': {
      'en': 'Already Have an Account',
      'es': 'Ya tienes una cuenta',
      'fr': 'Vous avez déjà un compte',
    },
    'e9n9xv7z': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // CreateAccount
  {
    'fqhfxosd': {
      'en': 'Create Account',
      'es': 'Crear una cuenta',
      'fr': 'Créer un compte',
    },
    '8r2ftoyt': {
      'en': 'Start learning with create your account',
      'es': 'Comience a aprender con crear su cuenta',
      'fr': 'Commencez à apprendre en créant votre compte',
    },
    'w8fbq6qd': {
      'en': 'Username',
      'es': 'Nombre de usuario',
      'fr': 'Nom d\'utilisateur',
    },
    '2sgtlbt7': {
      'en': 'Create your username',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    '5ejt2igx': {
      'en': 'Email or Phone Number',
      'es': 'Correo electrónico o número de teléfono',
      'fr': 'E-mail ou numéro de téléphone',
    },
    '8jit6pjo': {
      'en': 'Enter your email or phone number',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    '8hrnyurr': {
      'en': 'Password',
      'es': 'Contraseña',
      'fr': 'Mot de passe',
    },
    'e2zueymt': {
      'en': 'Create your password',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    '7318gst0': {
      'en': 'Create Account',
      'es': 'Crear una cuenta',
      'fr': 'Créer un compte',
    },
    'eqdiv2sl': {
      'en': 'Or using other method',
      'es': 'O usando otro método',
      'fr': 'Ou en utilisant une autre méthode',
    },
    'nt2a4i5y': {
      'en': 'Sign Up with Google',
      'es': 'Regístrate con Google',
      'fr': 'Inscrivez-vous avec Google',
    },
    '18pahsw4': {
      'en': 'Sign Up with Facebook',
      'es': 'Registrate con Facebook',
      'fr': 'Inscrivez-vous avec Facebook',
    },
    'tj5ofugi': {
      'en': 'Have an acccount',
      'es': 'tener una cuenta',
      'fr': 'Avoir un compte',
    },
    '96k4zm5b': {
      'en': 'Login',
      'es': 'Acceso',
      'fr': 'Se connecter',
    },
    'i6bq0pen': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // Verification
  {
    'lnxzjexp': {
      'en': 'Verification',
      'es': 'Verificación',
      'fr': 'Vérification',
    },
    'm8vt32wl': {
      'en': 'Verification Code',
      'es': 'Código de verificación',
      'fr': 'Le code de vérification',
    },
    'j0wt8bqq': {
      'en':
          'We have to sent the code verification 1234, Please enter the code to move forward',
      'es':
          'Tenemos que enviar el código de verificación 1234. Ingrese el código para seguir adelante.',
      'fr':
          'Nous devons envoyer le code de vérification 1234, veuillez entrer le code pour avancer',
    },
    'ou77jxtd': {
      'en': 'demo@email.com',
      'es': 'demostración@correo electrónico.com',
      'fr': 'démo@email.com',
    },
    'vfbmvgvb': {
      'en': 'Verify',
      'es': 'Verificar',
      'fr': 'Vérifier',
    },
    '5iqum420': {
      'en': 'Didn\'t recceive the code? ',
      'es': '¿No recibiste el código?',
      'fr': 'Vous n\'avez pas reçu le code ?',
    },
    '7axmi8vz': {
      'en': 'Resend',
      'es': 'Reenviar',
      'fr': 'Renvoyer',
    },
    'hvh480nv': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // Login
  {
    'o4igwwui': {
      'en': 'Republic of Zambia',
      'es': '',
      'fr': '',
    },
    '4el2a7mb': {
      'en': 'Livestock and Fisheries',
      'es': '',
      'fr': '',
    },
    '04jhum1e': {
      'en': 'Enter your credentials to access your account.',
      'es': '',
      'fr': '',
    },
    '6tcu26n3': {
      'en': 'Username',
      'es': '',
      'fr': '',
    },
    'qun7eipk': {
      'en': 'Password',
      'es': '',
      'fr': '',
    },
    'ssrxopcg': {
      'en': 'Keep me logged in',
      'es': '',
      'fr': '',
    },
    'bu16bp4o': {
      'en': 'Forgot Password?',
      'es': '',
      'fr': '',
    },
    'zs1fqozm': {
      'en':
          ' © 2026 SMART Zambia Institute - Electronic Government Division. All Rights Reserved.',
      'es': '',
      'fr': '',
    },
    '84xsjzjp': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // Home
  {
    '4r4m68iq': {
      'en': 'Welcome,',
      'es': '',
      'fr': '',
    },
    '457yvskp': {
      'en': '°c',
      'es': '',
      'fr': '',
    },
    'a0hpslva': {
      'en': 'Precipitation',
      'es': '',
      'fr': '',
    },
    'd9hc8yia': {
      'en': 'Humidity',
      'es': '',
      'fr': '',
    },
    'kl7ml051': {
      'en': 'Wind Speed',
      'es': '',
      'fr': '',
    },
    'aye5qnj1': {
      'en': 'Sync Statistics',
      'es': '',
      'fr': '',
    },
    'sp7dej69': {
      'en': 'Quick Actions',
      'es': '',
      'fr': '',
    },
    'yuxvfcy0': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // Detail
  {
    'mnx04jee': {
      'en': 'Farm product',
      'es': 'Detalle del menú',
      'fr': 'Détail du menu',
    },
    'djb2f3n5': {
      'en': 'Produce',
      'es': 'Fideos',
      'fr': 'Nouilles',
    },
    'mtpbo3c3': {
      'en': 'Organic heirloom tomatoes',
      'es': 'Fideos fritos a la parrilla con huevo especial',
      'fr': 'Nouilles grillées frites avec œuf spécial',
    },
    'vn8tgitw': {
      'en': 'Rating',
      'es': 'Clasificación',
      'fr': 'Notation',
    },
    '9qydxdue': {
      'en': '4,8',
      'es': '4,8',
      'fr': '4,8',
    },
    't0v4dcf1': {
      'en': 'Grown',
      'es': 'calorías',
      'fr': 'Calories',
    },
    'neg3msns': {
      'en': 'Willow Creek',
      'es': '124 kilocalorías',
      'fr': '124 Kcal',
    },
    '3arxnrib': {
      'en': 'Harvest',
      'es': 'Tiempo',
      'fr': 'Temps',
    },
    'disilbb6': {
      'en': 'Picked today',
      'es': '15 minutos',
      'fr': '15 min',
    },
    'r8xqexim': {
      'en': 'Description',
      'es': 'Descripción',
      'fr': 'Description',
    },
    'tz8hydwz': {
      'en':
          'Vine-ripened heirloom tomatoes, grown without synthetic pesticides and picked at peak freshness. A sweet, colorful seasonal favorite from Willow Creek Farm. ',
      'es':
          'Los fideos con verduras son un plato saludable de inspiración china en el que los fideos cocidos se saltean con muchas verduras. Además se condimenta el plato con un chorrito de salsas, vinagre y negro.',
      'fr':
          'Les nouilles aux légumes sont un plat sain d\'inspiration chinoise où les nouilles cuites sont sautées avec beaucoup de légumes. De plus, le plat est assaisonné d\'un peu de sauces, de vinaigre et de noir.',
    },
    'ofiu1ud3': {
      'en': 'Read More',
      'es': 'Leer más',
      'fr': 'En savoir plus',
    },
    '8u283qs4': {
      'en': 'Location',
      'es': 'Ubicación',
      'fr': 'Emplacement',
    },
    'cjnow4du': {
      'en': 'Open Location',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    'xm7euxs5': {
      'en': '\$ ',
      'es': 'ps',
      'fr': '\$',
    },
    'kjyn3b76': {
      'en': '35.25',
      'es': '35.25',
      'fr': '35h25',
    },
    'xv6cwiei': {
      'en': 'Add to Cart',
      'es': 'añadir a la cesta',
      'fr': 'Ajouter au panier',
    },
    'bzzsk2tt': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // DetailTwo
  {
    'nbdnof56': {
      'en': 'Farm product',
      'es': 'Detalle del menú',
      'fr': 'Détail du menu',
    },
    'j3p2m3nr': {
      'en': 'Pasture-raised farm eggs',
      'es': 'Fideos fritos a la parrilla con huevo especial',
      'fr': 'Nouilles grillées frites avec œuf spécial',
    },
    'lk71w8zc': {
      'en': '4,8',
      'es': '4,8',
      'fr': '4,8',
    },
    'sh4xuv53': {
      'en': 'Free range',
      'es': '124 kilocalorías',
      'fr': '124 Kcal',
    },
    'ni88nv7q': {
      'en': 'Collected today',
      'es': '15 minutos',
      'fr': '15 min',
    },
    'qp2vwesi': {
      'en': 'Description',
      'es': 'Descripción',
      'fr': 'Description',
    },
    'pmpuc2wi': {
      'en':
          'Fresh eggs from healthy, pasture-raised hens at Willow Creek Farm. Collected daily for rich golden yolks and exceptional flavor. ',
      'es':
          'Los fideos con verduras son un plato saludable de inspiración china en el que los fideos cocidos se saltean con muchas verduras. Además se condimenta el plato con un chorrito de salsas, vinagre y negro.',
      'fr':
          'Les nouilles aux légumes sont un plat sain d\'inspiration chinoise où les nouilles cuites sont sautées avec beaucoup de légumes. De plus, le plat est assaisonné d\'un peu de sauces, de vinaigre et de noir.',
    },
    'un5igpay': {
      'en': 'Read More',
      'es': 'Leer más',
      'fr': 'En savoir plus',
    },
    'dq83u7hh': {
      'en': 'Location',
      'es': 'Ubicación',
      'fr': 'Emplacement',
    },
    'dceucnoh': {
      'en': 'Open Location',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    '0n2lpldx': {
      'en': 'Reviews',
      'es': 'Reseñas',
      'fr': 'Commentaires',
    },
    'vgc5a2nk': {
      'en': 'See All',
      'es': 'Ver todo',
      'fr': 'Voir tout',
    },
    'b6kmz9rt': {
      'en':
          'Our hens roam open pasture and are cared for using sustainable farm practices. Each dozen is collected fresh and packed with care. ',
      'es':
          'Los fideos con verduras son un plato saludable de inspiración china en el que los fideos cocidos se saltean con muchas verduras. Además se condimenta el plato con un chorrito de salsas, vinagre y negro.',
      'fr':
          'Les nouilles aux légumes sont un plat sain d\'inspiration chinoise où les nouilles cuites sont sautées avec beaucoup de légumes. De plus, le plat est assaisonné d\'un peu de sauces, de vinaigre et de noir.',
    },
    'ckxkhh81': {
      'en': 'Read More',
      'es': 'Leer más',
      'fr': 'En savoir plus',
    },
    '07lvoimy': {
      'en': '\$ ',
      'es': 'ps',
      'fr': '\$',
    },
    'p7z4pmcv': {
      'en': '35.25',
      'es': '35.25',
      'fr': '35h25',
    },
    '8k65ncpp': {
      'en': 'Add to Cart',
      'es': 'añadir a la cesta',
      'fr': 'Ajouter au panier',
    },
    'i1oj2yib': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // Settings
  {
    'k9p4o7mq': {
      'en': 'General',
      'es': 'General',
      'fr': 'Général',
    },
    'huf27lxh': {
      'en': 'Edit Profile',
      'es': 'Editar perfil',
      'fr': 'Editer le profil',
    },
    'ds506agm': {
      'en': 'Change Password',
      'es': 'Cambiar la contraseña',
      'fr': 'Changer le mot de passe',
    },
    '9b6hsp48': {
      'en': 'Notifications',
      'es': 'Notificaciones',
      'fr': 'Notifications',
    },
    '5981i303': {
      'en': 'Security',
      'es': 'Seguridad',
      'fr': 'Sécurité',
    },
    'cow5ksut': {
      'en': 'Preferences',
      'es': 'Preferencias',
      'fr': 'Préférences',
    },
    'ivdshgsr': {
      'en': 'Legal and Policies',
      'es': 'Legales y Políticas',
      'fr': 'Mentions légales et politiques',
    },
    '33gpjjpl': {
      'en': 'Help & Support',
      'es': 'Servicio de asistencia',
      'fr': 'Support d\'aide',
    },
    '4k922abp': {
      'en': 'Logout',
      'es': 'Cerrar sesión',
      'fr': 'Se déconnecter',
    },
    'ihvwbj05': {
      'en': 'Livestock and Farmers System Version 1.0.12',
      'es': 'Foodcort Versión 1.0.12 Compilación 24',
      'fr': 'Foodcort version 1.0.12 version 24',
    },
    'vrt6zonq': {
      'en': 'Settings',
      'es': '',
      'fr': '',
    },
    'tpcxi4d9': {
      'en': 'Settings',
      'es': 'Configuración',
      'fr': 'Paramètre',
    },
  },
  // EditProfile
  {
    'czlgmhds': {
      'en': 'Edit Profile',
      'es': 'Editar perfil',
      'fr': 'Editer le profil',
    },
    '36zgxj4d': {
      'en': 'Username',
      'es': 'Nombre de usuario',
      'fr': 'Nom d\'utilisateur',
    },
    '26vvro6n': {
      'en': 'Create your username',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    '18dmglcv': {
      'en': 'Hendrix',
      'es': 'Hendrix',
      'fr': 'Hendrix',
    },
    'y62t4x4v': {
      'en': 'Email or Phone Number',
      'es': 'Correo electrónico o número de teléfono',
      'fr': 'E-mail ou numéro de téléphone',
    },
    'o7swy5hk': {
      'en': 'Enter your email or phone number',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    'atadv3g7': {
      'en': 'demo@email.com',
      'es': 'demostración@correo electrónico.com',
      'fr': 'démo@email.com',
    },
    '8c7103h3': {
      'en': 'Account Liked With',
      'es': 'Cuenta que le ha gustado',
      'fr': 'Compte aimé avec',
    },
    'w6ao9nf7': {
      'en': 'Google connected.',
      'es': 'Google conectado.',
      'fr': 'Google connecté.',
    },
    '2es027e3': {
      'en': 'Connect device',
      'es': 'Conectar dispositivo',
      'fr': 'Connecter l\'appareil',
    },
    'vrtr6uvq': {
      'en': 'Save Changes',
      'es': 'Guardar cambios',
      'fr': 'Sauvegarder les modifications',
    },
    'ubo5xh9z': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // ChangePassword
  {
    'qta47nw1': {
      'en': 'Change Password',
      'es': 'Cambiar la contraseña',
      'fr': 'Changer le mot de passe',
    },
    'm44q6y3o': {
      'en': 'New Password',
      'es': 'Nueva contraseña',
      'fr': 'nouveau mot de passe',
    },
    'u3021n5n': {
      'en': 'Enter new password',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    '8dzaf869': {
      'en': 'Confirm Password',
      'es': 'confirmar Contraseña',
      'fr': 'Confirmez le mot de passe',
    },
    'sk6ddu2h': {
      'en': 'Confirm your new password',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    'hi2yymxk': {
      'en': 'Chnage Now',
      'es': 'Cambiar ahora',
      'fr': 'Changement maintenant',
    },
    '92rkz0wl': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
    },
  },
  // FarmerRegistrationPage
  {
    '7u1vvxy9': {
      'en': 'Find the Farmer',
      'es': '',
      'fr': '',
    },
    '0790iro4': {
      'en':
          'Search the device records first. If there is no match, try another identifier before creating a new registration.',
      'es': '',
      'fr': '',
    },
    'h6kxxpsh': {
      'en': 'NRC number',
      'es': '',
      'fr': '',
    },
    'irteik39': {
      'en': 'e.g. 123456/78/1',
      'es': '',
      'fr': '',
    },
    'o6wom1ec': {
      'en': 'Mobile number',
      'es': '',
      'fr': '',
    },
    'in2jp6zh': {
      'en': '0970000000',
      'es': '',
      'fr': '',
    },
    'tihywy9h': {
      'en': 'Search by Phone',
      'es': '',
      'fr': '',
    },
    '5jh40yv8': {
      'en': 'Farmer found',
      'es': '',
      'fr': '',
    },
    'psjk2h29': {
      'en': 'No Farmer found',
      'es': '',
      'fr': '',
    },
    '4bb8rc0o': {
      'en': 'Farmer Registration',
      'es': '',
      'fr': '',
    },
    'ww60o29q': {
      'en':
          'Enter the farmer’s personal and identification information. Drafts can be saved on this device while offline.',
      'es': '',
      'fr': '',
    },
    'v6ncapxa': {
      'en': 'NRC number *',
      'es': '',
      'fr': '',
    },
    'z8th5trg': {
      'en': '123456/78/1',
      'es': '',
      'fr': '',
    },
    't6lovc2w': {
      'en': 'Mobile number *',
      'es': '',
      'fr': '',
    },
    'fkbuhtq7': {
      'en': '+260 97 000 0000',
      'es': '',
      'fr': '',
    },
    'ws3xxvgj': {
      'en': 'First name',
      'es': '',
      'fr': '',
    },
    'ztyx0bu2': {
      'en': 'First name',
      'es': '',
      'fr': '',
    },
    '4e7of9dg': {
      'en': 'Middle name',
      'es': '',
      'fr': '',
    },
    'bhma05w7': {
      'en': 'Optional',
      'es': '',
      'fr': '',
    },
    '528om46p': {
      'en': 'Surname *',
      'es': '',
      'fr': '',
    },
    '028xzisx': {
      'en': 'Surname',
      'es': '',
      'fr': '',
    },
    'mfe40mg7': {
      'en': 'Household head name',
      'es': '',
      'fr': '',
    },
    'l7ytiid0': {
      'en': 'Full name',
      'es': '',
      'fr': '',
    },
    'jpog3038': {
      'en': 'Email',
      'es': '',
      'fr': '',
    },
    'rt5r0k6j': {
      'en': 'name@example.com',
      'es': '',
      'fr': '',
    },
    'an6ifwri': {
      'en': 'Male',
      'es': '',
      'fr': '',
    },
    'm81c26fp': {
      'en': 'Female',
      'es': '',
      'fr': '',
    },
    'ee9j0qz1': {
      'en': 'Select farmer type',
      'es': '',
      'fr': '',
    },
    'ehxh0dj9': {
      'en': 'Farmer type *',
      'es': '',
      'fr': '',
    },
    'ozfwp5t8': {
      'en': 'Small-scale',
      'es': '',
      'fr': '',
    },
    'yvj8i7v8': {
      'en': 'Commercial',
      'es': '',
      'fr': '',
    },
    '588lh196': {
      'en': 'Lead farmer',
      'es': '',
      'fr': '',
    },
    'jclskasa': {
      'en': 'Other',
      'es': '',
      'fr': '',
    },
    '0u1glrqq': {
      'en': 'Select age group',
      'es': '',
      'fr': '',
    },
    'pcyx4gbd': {
      'en': 'Farmer type *',
      'es': '',
      'fr': '',
    },
    '3k6261zi': {
      'en': 'Youth (18-35)',
      'es': '',
      'fr': '',
    },
    'h5ehjgdd': {
      'en': 'Adult (36-59)',
      'es': '',
      'fr': '',
    },
    '2ztzywxm': {
      'en': 'Senior (60+)',
      'es': '',
      'fr': '',
    },
    '7vjrhsjn': {
      'en': 'Farmer number',
      'es': '',
      'fr': '',
    },
    '2uo4rgm4': {
      'en': 'Assigned farmer number',
      'es': '',
      'fr': '',
    },
    'doe5e17v': {
      'en': 'Village',
      'es': '',
      'fr': '',
    },
    'bikkqtug': {
      'en': 'Village name',
      'es': '',
      'fr': '',
    },
    '05k3ojkp': {
      'en': 'Farmer group/cooperative',
      'es': '',
      'fr': '',
    },
    'j2a4tvp1': {
      'en': 'Group name',
      'es': '',
      'fr': '',
    },
    'fds27lgj': {
      'en': 'Select agricultural block',
      'es': '',
      'fr': '',
    },
    's0skkwqo': {
      'en': 'Search...',
      'es': '',
      'fr': '',
    },
    'v5q4uvmk': {
      'en': 'Home veterinary camp *',
      'es': '',
      'fr': '',
    },
    '5do8t5gc': {
      'en': 'Chibombo',
      'es': '',
      'fr': '',
    },
    '3v00gutn': {
      'en': 'Chitanda',
      'es': '',
      'fr': '',
    },
    '06d7zidm': {
      'en': 'Mungwi',
      'es': '',
      'fr': '',
    },
    'cbhc7iob': {
      'en': 'Select veterinary camp',
      'es': '',
      'fr': '',
    },
    'zibqmxhq': {
      'en': 'Home veterinary camp *',
      'es': '',
      'fr': '',
    },
    '9r7ivupp': {
      'en': 'Camp 1 - Chibombo',
      'es': '',
      'fr': '',
    },
    'fp553s86': {
      'en': 'Camp 2 - Lusaka',
      'es': '',
      'fr': '',
    },
    '170m6k3e': {
      'en': 'Camp 3 - Chongwe',
      'es': '',
      'fr': '',
    },
    'ekhyea5q': {
      'en': 'Farm Details',
      'es': '',
      'fr': '',
    },
    '0lhq10cl': {
      'en': 'Farm name *',
      'es': '',
      'fr': '',
    },
    'u6vczmg1': {
      'en': 'Farm name',
      'es': '',
      'fr': '',
    },
    '0uvlk8ub': {
      'en': 'Farm village *',
      'es': '',
      'fr': '',
    },
    'l57fwxsc': {
      'en': 'Village name',
      'es': '',
      'fr': '',
    },
    'oc70j3g5': {
      'en': 'Get Coordinates',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    '6ynft5av': {
      'en': 'Farm latitude',
      'es': '',
      'fr': '',
    },
    '4p183alw': {
      'en': 'e.g. -15.4167',
      'es': '',
      'fr': '',
    },
    'b96o2put': {
      'en': 'Farm longitude *',
      'es': '',
      'fr': '',
    },
    '7g3jjpyv': {
      'en': 'e.g. 28.2833',
      'es': '',
      'fr': '',
    },
    'v1uqyan2': {
      'en': 'Farm location description',
      'es': '',
      'fr': '',
    },
    'h1qmqf4r': {
      'en': 'Landmark or directions',
      'es': '',
      'fr': '',
    },
    'qhw18szp': {
      'en': 'Add Farm',
      'es': '',
      'fr': '',
    },
    'o27apzw0': {
      'en':
          'I confirm that the information provided has been reviewed and that the farmer has consented to the collection and processing of their information.',
      'es': '',
      'fr': '',
    },
    'i2he2472': {
      'en': 'Enter NRC number',
      'es': '',
      'fr': '',
    },
    'yqk40p5w': {
      'en': 'Enter mobile number',
      'es': '',
      'fr': '',
    },
    'aibm8gq6': {
      'en': 'Enter first name',
      'es': '',
      'fr': '',
    },
    'eop1ebnz': {
      'en': 'Enter surname',
      'es': '',
      'fr': '',
    },
    'nrc9qw3w': {
      'en': 'Enter village',
      'es': '',
      'fr': '',
    },
    '6jmklilo': {
      'en': 'Enter livestock count',
      'es': '',
      'fr': '',
    },
    'w0y7s53y': {
      'en': 'Enter farm name',
      'es': '',
      'fr': '',
    },
    'kv2ji6g3': {
      'en': 'Enter farm village',
      'es': '',
      'fr': '',
    },
    '0lcxbvsu': {
      'en': 'Enter farm latitude',
      'es': '',
      'fr': '',
    },
    '9qcgjsh2': {
      'en': 'Enter farm longitude',
      'es': '',
      'fr': '',
    },
    'j7teocq7': {
      'en': 'Enter livestock species',
      'es': '',
      'fr': '',
    },
    'gy9cgu19': {
      'en': 'Enter production type',
      'es': '',
      'fr': '',
    },
    'kv1qu9j1': {
      'en': 'Save Farmer',
      'es': '',
      'fr': '',
    },
    'kyadrjgh': {
      'en': 'New Farmer',
      'es': '',
      'fr': '',
    },
  },
  // history
  {
    'fh0e0onf': {
      'en': 'History',
      'es': '',
      'fr': '',
    },
    'uh190twm': {
      'en': 'Pending',
      'es': '',
      'fr': '',
    },
    'hbqbe46d': {
      'en': 'Farmer Information',
      'es': '',
      'fr': '',
    },
    '3j8eatlq': {
      'en': 'NRC',
      'es': '',
      'fr': '',
    },
    'wygtqtnj': {
      'en': 'Synced',
      'es': '',
      'fr': '',
    },
    'tkcbfn8b': {
      'en': 'Farmer Information',
      'es': '',
      'fr': '',
    },
    'kjuqmd84': {
      'en': 'NRC',
      'es': '',
      'fr': '',
    },
    'rtjusjcq': {
      'en': 'Unsynced',
      'es': '',
      'fr': '',
    },
    '0dkz540u': {
      'en': 'Farmer Information',
      'es': '',
      'fr': '',
    },
    '2jkg8qcn': {
      'en': 'NRC',
      'es': '',
      'fr': '',
    },
  },
  // AddExtraItem
  {
    '4wms16ni': {
      'en': 'Beef',
      'es': 'Carne de res',
      'fr': 'Bœuf',
    },
    'ejo6z1g1': {
      'en': '1 Slice',
      'es': '1 rebanada',
      'fr': '1 tranche',
    },
  },
  // MyOrderItem
  {
    '0kkxg04l': {
      'en': 'Willow Creek Farm',
      'es': 'Delinas Resto',
      'fr': 'Délinas Resto',
    },
    'ul6qwuuh': {
      'en': 'Date',
      'es': 'Fecha',
      'fr': 'Date',
    },
    '7sa1sgoe': {
      'en': 'Nov 10, 2026',
      'es': '29 dic 2022',
      'fr': '29 décembre 2022',
    },
    'v2q7ytxk': {
      'en': 'Price',
      'es': 'Precio',
      'fr': 'Prix',
    },
    '7ps520k7': {
      'en': '\$35.05',
      'es': '\$35.05',
      'fr': '35,05 \$',
    },
    'p1ci0hje': {
      'en': 'Detail',
      'es': 'Reclame el descuento',
      'fr': 'Réclamez la réduction',
    },
    'qj8muj7x': {
      'en': 'Tracking',
      'es': 'Seguimiento',
      'fr': 'Suivi',
    },
  },
  // ButtonOrderStatus
  {
    'eh2zj9q4': {
      'en': 'On Progress',
      'es': 'En progreso',
      'fr': 'En progrès',
    },
  },
  // choiceChips
  {
    '3cs5frli': {
      'en': 'Crops',
      'es': '',
      'fr': '',
    },
    '26z6414x': {
      'en': 'Animals',
      'es': '',
      'fr': '',
    },
    'ipm18b5v': {
      'en': 'Feed',
      'es': '',
      'fr': '',
    },
    'gxp9ix6b': {
      'en': 'Fruits',
      'es': '',
      'fr': '',
    },
    'd1fynyjy': {
      'en': 'Fields',
      'es': '',
      'fr': '',
    },
  },
  // statsDashboard
  {
    '2kpie0ov': {
      'en': 'Farmers',
      'es': '',
      'fr': '',
    },
    'vdsnyo7o': {
      'en': 'Created',
      'es': '',
      'fr': '',
    },
    '9qjaq15z': {
      'en': 'Pending',
      'es': '',
      'fr': '',
    },
    'bcaczl4k': {
      'en': 'Failed',
      'es': '',
      'fr': '',
    },
  },
  // statsDashboard2
  {
    'repfgx69': {
      'en': 'Farmers Registered',
      'es': '',
      'fr': '',
    },
    'c8znmq33': {
      'en': 'Synced',
      'es': '',
      'fr': '',
    },
    '91qfrbhm': {
      'en': 'Pending Upload',
      'es': '',
      'fr': '',
    },
    'hqcwthp2': {
      'en': 'Unsynced',
      'es': '',
      'fr': '',
    },
  },
  // mainMenu
  {
    'g0t1rhh1': {
      'en': 'Find a Farmer',
      'es': '',
      'fr': '',
    },
    '7razpyn9': {
      'en': 'Capture a new farmer',
      'es': '',
      'fr': '',
    },
    '2q3rbfvo': {
      'en': 'Audit Farmer',
      'es': '',
      'fr': '',
    },
    'gmgpt5ii': {
      'en': 'Conduct assessment',
      'es': '',
      'fr': '',
    },
    'ov3pmxgo': {
      'en': 'Recent Activity',
      'es': '',
      'fr': '',
    },
    'jw8ginqi': {
      'en': 'Needs your attention',
      'es': '',
      'fr': '',
    },
    'l8mcf8sx': {
      'en': 'Submit a Report',
      'es': '',
      'fr': '',
    },
    '59oibjha': {
      'en': 'Conduct assessment',
      'es': '',
      'fr': '',
    },
  },
  // carousel
  {
    'eyff3doi': {
      'en': 'Farmer Capture',
      'es': '',
      'fr': '',
    },
    'd9xnh316': {
      'en':
          'Farmer and farm capture\tDrafts on the web and offline on Android; NRC and phone number mandatory',
      'es': '',
      'fr': '',
    },
    'v5xrvx84': {
      'en': 'ZIAMIS Lookup',
      'es': '',
      'fr': '',
    },
    '3huecd1n': {
      'en':
          'Farmer lookup by NRC, then phone, starting with the ZIAMIS sample file and moving to the live ZIAMIS API',
      'es': '',
      'fr': '',
    },
    'op9s88na': {
      'en': 'Users, Roles and Access',
      'es': '',
      'fr': '',
    },
    '0s2b5yrl': {
      'en':
          'Users, roles and access\tRoles by area and level, managed by the National System Administrator.',
      'es': '',
      'fr': '',
    },
    'l30qsn71': {
      'en': 'Central Geography',
      'es': '',
      'fr': '',
    },
    'ecnz6rdk': {
      'en':
          'Imported from Excel to start, then synced with Mulimi360; filtered and shown on a map.',
      'es': '',
      'fr': '',
    },
  },
  // recentGeoReports
  {
    'bera14m3': {
      'en': 'Recent Geo Updates',
      'es': '',
      'fr': '',
    },
    '5dvp6cld': {
      'en': 'Latest geographic data from your area',
      'es': '',
      'fr': '',
    },
  },
  // Miscellaneous
  {
    'b3u7as3r': {
      'en': 'Create Account',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    'ctqamqlc': {
      'en': 'Create your username',
      'es': 'Crea tu nombre de usuario',
      'fr': 'Créez votre nom d\'utilisateur',
    },
    'umpm3yh5': {
      'en': 'Sign Up with Google',
      'es': 'Verificar',
      'fr': 'Vérifier',
    },
    'u17s3o3i': {
      'en': 'Let\'s find the food you like',
      'es': 'Busquemos la comida que te gusta.',
      'fr': 'Trouvons la nourriture que vous aimez',
    },
    'm470nw6c': {
      'en': 'San Diego, CA',
      'es': 'San Diego, California, EE.UU.',
      'fr': 'San Diego, Californie',
    },
    'tkq1nhez': {
      'en': 'Recommended',
      'es': 'Recomendado',
      'fr': 'Recommandé',
    },
    'amak33fx': {
      'en': 'Cancel',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    '5hctr45y': {
      'en': 'Add to Cart',
      'es': 'añadir a la cesta',
      'fr': 'Ajouter au panier',
    },
    'fazi37bo': {
      'en': 'Get Discount',
      'es': 'Reclame el descuento',
      'fr': 'Réclamez la réduction',
    },
    '6on3f8zv': {
      'en': 'Enter voucher code',
      'es': 'Ingrese código de descuento',
      'fr': 'Entrer le code du bon',
    },
    'vc3k7k6z': {
      'en': 'Hamburgers',
      'es': 'hamburguesas',
      'fr': 'Hamburgers',
    },
    'cvmlykt8': {
      'en': 'On Progress',
      'es': 'En progreso',
      'fr': 'En progrès',
    },
    'ogz0ss6o': {
      'en': 'Edit Profile',
      'es': 'Editar perfil',
      'fr': 'Editer le profil',
    },
    'cpbcsw9m': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'zi2yt9e7': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'vnau18bv': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'lktg3dy4': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'fjabeg9r': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '7yw004o2': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'xsjq375t': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'xiyzhulx': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'm3u1mw7e': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'dvzeat75': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '4bdekwbm': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'rvm9rdle': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '3uxb43tw': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'g8ay9flm': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '0raeaqd3': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'j3d762mc': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'jzepjy1z': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'dlctomaa': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'fdy7k4vs': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'o37sr5xj': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'v8s1znh7': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'jg3a7edz': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'pcwstkno': {
      'en': '',
      'es': '',
      'fr': '',
    },
  },
].reduce((a, b) => a..addAll(b));

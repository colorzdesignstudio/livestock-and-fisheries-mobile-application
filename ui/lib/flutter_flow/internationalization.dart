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
    'kyadrjgh': {
      'en': 'New Farmer',
      'es': '',
      'fr': '',
    },
    'r5fzne1y': {
      'en': 'Find the Farmer',
      'es': '',
      'fr': '',
    },
    'hgqsge49': {
      'en':
          'Search the device records first. If there is no match, try another identifier before creating a new registration.',
      'es': '',
      'fr': '',
    },
    'gr7nj7z8': {
      'en': 'NRC Number',
      'es': '',
      'fr': '',
    },
    '12b82kak': {
      'en': 'e.g. 123456/78/1',
      'es': '',
      'fr': '',
    },
    'gsr84789': {
      'en': 'Phone Number',
      'es': '',
      'fr': '',
    },
    'dd380vg2': {
      'en': 'e.g. 0971234567',
      'es': '',
      'fr': '',
    },
    'xtpk04ku': {
      'en': 'Search by Phone',
      'es': '',
      'fr': '',
    },
    'px1l3sw9': {
      'en': 'Farmer found',
      'es': '',
      'fr': '',
    },
    '2x38soo1': {
      'en': 'No Farmer found',
      'es': '',
      'fr': '',
    },
    'yq6ybdhk': {
      'en': 'Farmer Registration',
      'es': '',
      'fr': '',
    },
    '91s6e7u0': {
      'en':
          'Enter the farmer’s personal and identification information. Drafts can be saved on this device while offline.',
      'es': '',
      'fr': '',
    },
    'kty0a6ue': {
      'en': 'NRC Number *',
      'es': '',
      'fr': '',
    },
    'cij4gxss': {
      'en': '123456/78/1',
      'es': '',
      'fr': '',
    },
    'ar2sz9sd': {
      'en': 'Phone Number *',
      'es': '',
      'fr': '',
    },
    '0paz2two': {
      'en': 'e.g. 0971234567',
      'es': '',
      'fr': '',
    },
    'owzhwlkq': {
      'en': 'First Name *',
      'es': '',
      'fr': '',
    },
    'rlb3g8iu': {
      'en': 'Middle Name',
      'es': '',
      'fr': '',
    },
    '8whl7td4': {
      'en': 'Optional',
      'es': '',
      'fr': '',
    },
    '69zw4l0s': {
      'en': 'Surname *',
      'es': '',
      'fr': '',
    },
    'jd7jhjl8': {
      'en': 'Household head name *',
      'es': '',
      'fr': '',
    },
    's1z7ga0i': {
      'en': 'Full name',
      'es': '',
      'fr': '',
    },
    '1coj0nf8': {
      'en': 'Email',
      'es': '',
      'fr': '',
    },
    't5lgj577': {
      'en': 'name@example.com',
      'es': '',
      'fr': '',
    },
    'o4npw9sb': {
      'en': 'Male',
      'es': '',
      'fr': '',
    },
    'mfoy4ymr': {
      'en': 'Female',
      'es': '',
      'fr': '',
    },
    'iikf2rk7': {
      'en': 'Select Farmer Type',
      'es': '',
      'fr': '',
    },
    'kiemraf1': {
      'en': 'Farmer type *',
      'es': '',
      'fr': '',
    },
    'r3akeqnl': {
      'en': 'Small-scale',
      'es': '',
      'fr': '',
    },
    'dbamenw1': {
      'en': 'Commercial',
      'es': '',
      'fr': '',
    },
    'kmmbiyii': {
      'en': 'Lead farmer',
      'es': '',
      'fr': '',
    },
    'e4xba9lu': {
      'en': 'Other',
      'es': '',
      'fr': '',
    },
    'saw78qpy': {
      'en': 'Select Age Group',
      'es': '',
      'fr': '',
    },
    'g0uyqujv': {
      'en': 'Farmer type *',
      'es': '',
      'fr': '',
    },
    'z2ies7sf': {
      'en': 'Youth (18-35)',
      'es': '',
      'fr': '',
    },
    'd8jsa6hg': {
      'en': 'Adult (36-59)',
      'es': '',
      'fr': '',
    },
    '5gwihjto': {
      'en': 'Senior (60+)',
      'es': '',
      'fr': '',
    },
    'c17h4mvq': {
      'en': 'Farmer Number',
      'es': '',
      'fr': '',
    },
    'eksb1og3': {
      'en': 'Village',
      'es': '',
      'fr': '',
    },
    'gb7y17z5': {
      'en': 'Farmer Group/Cooperative',
      'es': '',
      'fr': '',
    },
    'vp7nwvu5': {
      'en': 'Select Ward',
      'es': '',
      'fr': '',
    },
    'rxvqkd63': {
      'en': 'Home veterinary camp *',
      'es': '',
      'fr': '',
    },
    'o6l4j6j9': {
      'en': 'Camp 1 - Chibombo',
      'es': '',
      'fr': '',
    },
    '1svxahxf': {
      'en': 'Camp 2 - Lusaka',
      'es': '',
      'fr': '',
    },
    '7i8o6e7l': {
      'en': 'Camp 3 - Chongwe',
      'es': '',
      'fr': '',
    },
    'heoqm946': {
      'en': 'Select Veterinary Camp',
      'es': '',
      'fr': '',
    },
    'hjezu3kp': {
      'en': 'Home veterinary camp *',
      'es': '',
      'fr': '',
    },
    'eg4qqv3k': {
      'en': 'Camp 1 - Chibombo',
      'es': '',
      'fr': '',
    },
    'rwbz37cw': {
      'en': 'Camp 2 - Lusaka',
      'es': '',
      'fr': '',
    },
    'qmml4a3a': {
      'en': 'Camp 3 - Chongwe',
      'es': '',
      'fr': '',
    },
    '2fj086g2': {
      'en': 'Farm Details',
      'es': '',
      'fr': '',
    },
    'dvhs4jyf': {
      'en': 'Farm Name *',
      'es': '',
      'fr': '',
    },
    'gr4savr2': {
      'en': 'Farm Village *',
      'es': '',
      'fr': '',
    },
    'sd9l4ozg': {
      'en': 'Get Coordinates',
      'es': 'Cancelar',
      'fr': 'Annuler',
    },
    'qxcnn15j': {
      'en': 'Farm Latitude *',
      'es': '',
      'fr': '',
    },
    'gqjny5fu': {
      'en': 'e.g. -15.4167',
      'es': '',
      'fr': '',
    },
    'uos917t4': {
      'en': 'Farm Longitude *',
      'es': '',
      'fr': '',
    },
    '9hp458ki': {
      'en': 'e.g. 28.2833',
      'es': '',
      'fr': '',
    },
    '0ktse80s': {
      'en': 'Farm Location Description',
      'es': '',
      'fr': '',
    },
    'aqcyt3wx': {
      'en': 'Landmark or directions',
      'es': '',
      'fr': '',
    },
    'i0eftm5y': {
      'en': 'Livestock',
      'es': 'Fideos fritos a la parrilla con huevo especial',
      'fr': 'Nouilles grillées frites avec œuf spécial',
    },
    '4hzlmh67': {
      'en': 'Select species...',
      'es': '',
      'fr': '',
    },
    'avl7l8w9': {
      'en': 'Home veterinary camp *',
      'es': '',
      'fr': '',
    },
    'hod2fsfg': {
      'en': 'Pigs',
      'es': '',
      'fr': '',
    },
    'us5quiqk': {
      'en': 'Cattle',
      'es': '',
      'fr': '',
    },
    'jpwk82u7': {
      'en': 'Goats',
      'es': '',
      'fr': '',
    },
    'bi13llxl': {
      'en': 'Chickens',
      'es': '',
      'fr': '',
    },
    'k0ssilet': {
      'en': 'Sheep',
      'es': '',
      'fr': '',
    },
    'ujj6x899': {
      'en': 'Add Farm',
      'es': '',
      'fr': '',
    },
    'zqr83w8s': {
      'en':
          'I confirm that the information provided has been reviewed and that the farmer has consented to the collection and processing of their information.',
      'es': '',
      'fr': '',
    },
    '361312of': {
      'en': 'Enter NRC number',
      'es': '',
      'fr': '',
    },
    'wnjsh7no': {
      'en': 'Enter mobile number',
      'es': '',
      'fr': '',
    },
    'ud4klf63': {
      'en': 'Enter first name',
      'es': '',
      'fr': '',
    },
    '5zh4vfw8': {
      'en': 'Enter surname',
      'es': '',
      'fr': '',
    },
    '7r7lvst1': {
      'en': 'Enter village',
      'es': '',
      'fr': '',
    },
    '0m0grlsx': {
      'en': 'Enter livestock count',
      'es': '',
      'fr': '',
    },
    'vcxcbqyo': {
      'en': 'Enter farm name',
      'es': '',
      'fr': '',
    },
    'lzhvx2t7': {
      'en': 'Enter farm village',
      'es': '',
      'fr': '',
    },
    'bojmqq9t': {
      'en': 'Enter farm latitude',
      'es': '',
      'fr': '',
    },
    '68a44if9': {
      'en': 'Enter farm longitude',
      'es': '',
      'fr': '',
    },
    'kli4662d': {
      'en': 'Enter livestock species',
      'es': '',
      'fr': '',
    },
    'uwiawcdv': {
      'en': 'Enter production type',
      'es': '',
      'fr': '',
    },
    'r0wtnnok': {
      'en': 'Save Farmer',
      'es': '',
      'fr': '',
    },
  },
  // SyncCentre
  {
    'fh0e0onf': {
      'en': 'Sync Centre',
      'es': '',
      'fr': '',
    },
    'uh190twm': {
      'en': 'Pending',
      'es': '',
      'fr': '',
    },
    'wygtqtnj': {
      'en': 'Synced',
      'es': '',
      'fr': '',
    },
    'rtjusjcq': {
      'en': 'Unsynced',
      'es': '',
      'fr': '',
    },
  },
  // Maps
  {
    'rn7pq4r0': {
      'en': 'Maps',
      'es': '',
      'fr': '',
    },
    '7o0omszv': {
      'en': 'Satelite',
      'es': '',
      'fr': '',
    },
    'sqn1j8dn': {
      'en': 'Outdoor',
      'es': '',
      'fr': '',
    },
    'd07q15sv': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '6g9e1lq1': {
      'en': 'e.g. -15.4167',
      'es': '',
      'fr': '',
    },
    'oh4dox1s': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'wrib0yac': {
      'en': 'e.g. 28.2833',
      'es': '',
      'fr': '',
    },
    '6paa14w9': {
      'en': '',
      'es': '',
      'fr': '',
    },
    '6nr1k4qp': {
      'en': 'e.g. Shibuyunji District',
      'es': '',
      'fr': '',
    },
  },
  // farmerProfile
  {
    'f69s8erf': {
      'en': 'Farmer Record',
      'es': '',
      'fr': '',
    },
    'nvobsgw6': {
      'en': 'Personal Information',
      'es': '',
      'fr': '',
    },
    '4u2t5owm': {
      'en':
          'The farmer’s personal and identification information can be reviewed below.',
      'es': '',
      'fr': '',
    },
    'onp4tj8u': {
      'en': 'First name',
      'es': '',
      'fr': '',
    },
    'awtqnxvn': {
      'en': 'First name',
      'es': '',
      'fr': '',
    },
    'dgz28l2j': {
      'en': 'Middle name',
      'es': '',
      'fr': '',
    },
    'acd7o5pd': {
      'en': 'Optional',
      'es': '',
      'fr': '',
    },
    'r6sknpcx': {
      'en': 'Surname',
      'es': '',
      'fr': '',
    },
    'a651ld8h': {
      'en': 'Surname',
      'es': '',
      'fr': '',
    },
    'mb55ra72': {
      'en': 'NRC number',
      'es': '',
      'fr': '',
    },
    'ryf2xkgd': {
      'en': 'e.g 123456/78/1',
      'es': '',
      'fr': '',
    },
    'hrgi10y9': {
      'en': 'Phone number',
      'es': '',
      'fr': '',
    },
    'y8siyvy8': {
      'en': 'e.g +260971234567',
      'es': '',
      'fr': '',
    },
    'qwpg2zc9': {
      'en': 'Household head name',
      'es': '',
      'fr': '',
    },
    'direyqe0': {
      'en': 'Full name',
      'es': '',
      'fr': '',
    },
    '63nzy0ls': {
      'en': 'Email',
      'es': '',
      'fr': '',
    },
    '4ashjt2t': {
      'en': 'name@example.com',
      'es': '',
      'fr': '',
    },
    'ih9hy5zb': {
      'en': 'Gender',
      'es': '',
      'fr': '',
    },
    'vb55y33h': {
      'en': 'name@example.com',
      'es': '',
      'fr': '',
    },
    '6bn6tdhd': {
      'en': 'Farmer Type',
      'es': '',
      'fr': '',
    },
    'hp59yhfd': {
      'en': 'name@example.com',
      'es': '',
      'fr': '',
    },
    'c0w76sof': {
      'en': 'Village',
      'es': '',
      'fr': '',
    },
    'z5ps5uso': {
      'en': 'Village name',
      'es': '',
      'fr': '',
    },
    'je574qrr': {
      'en': 'Farmer group/cooperative',
      'es': '',
      'fr': '',
    },
    'bk0via76': {
      'en': 'Group name',
      'es': '',
      'fr': '',
    },
    'wjqc1zkh': {
      'en': 'Enter NRC number',
      'es': '',
      'fr': '',
    },
    'irh4b9ie': {
      'en': 'Enter mobile number',
      'es': '',
      'fr': '',
    },
    '30zbhdzt': {
      'en': 'Enter first name',
      'es': '',
      'fr': '',
    },
    'nzpiqyx3': {
      'en': 'Enter surname',
      'es': '',
      'fr': '',
    },
    'qpqvmi9u': {
      'en': 'Enter village',
      'es': '',
      'fr': '',
    },
    '7udhrchy': {
      'en': 'Enter livestock count',
      'es': '',
      'fr': '',
    },
    'bej6q62o': {
      'en': 'Enter farm name',
      'es': '',
      'fr': '',
    },
    'j95j8k8s': {
      'en': 'Enter farm village',
      'es': '',
      'fr': '',
    },
    'najbkc8e': {
      'en': 'Enter farm latitude',
      'es': '',
      'fr': '',
    },
    'nvr6grgg': {
      'en': 'Enter farm longitude',
      'es': '',
      'fr': '',
    },
    'xbafx4rg': {
      'en': 'Enter livestock species',
      'es': '',
      'fr': '',
    },
    'nfizjqz4': {
      'en': 'Enter production type',
      'es': '',
      'fr': '',
    },
  },
  // verificationPage
  {
    'tzhi726y': {
      'en': 'Verification Code',
      'es': 'Código de verificación',
      'fr': 'Le code de vérification',
    },
    'dxnvm6wi': {
      'en': 'We have to sent a verification code to ',
      'es': '',
      'fr': '',
    },
    '219onn6i': {
      'en': '.  Please enter the code to proceed.',
      'es': '',
      'fr': '',
    },
    'pm0tk10m': {
      'en': 'Didn\'t get the verification code? ',
      'es': '',
      'fr': '',
    },
    'bwtldt1l': {
      'en': 'Resend',
      'es': '',
      'fr': '',
    },
    '6swyvzvo': {
      'en': 'Home',
      'es': 'Hogar',
      'fr': 'Maison',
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
    '9qjaq15z': {
      'en': 'Pending',
      'es': '',
      'fr': '',
    },
    'vdsnyo7o': {
      'en': 'Synced',
      'es': '',
      'fr': '',
    },
    'bcaczl4k': {
      'en': 'Unsynced',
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
  // FarmDetails
  {
    '1c8v1is9': {
      'en': 'Remove',
      'es': '',
      'fr': '',
    },
    't4vl359i': {
      'en': 'Village',
      'es': '',
      'fr': '',
    },
    'qk59xxnq': {
      'en': 'Latitude',
      'es': '',
      'fr': '',
    },
    'zlz8chio': {
      'en': 'Latitude',
      'es': '',
      'fr': '',
    },
    '8aigz3kj': {
      'en': 'Location Description',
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
    '2v7iy7xl': {
      'en': '',
      'es': '',
      'fr': '',
    },
    'd8nhwahm': {
      'en':
          'In order to upload photos, this app requires to access your photo library.',
      'es': '',
      'fr': '',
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

import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _csrfToken = await secureStorage.getString('ff_csrfToken') ?? _csrfToken;
    });
    await _safeInitAsync(() async {
      _currentPage =
          await secureStorage.getString('ff_currentPage') ?? _currentPage;
    });
    await _safeInitAsync(() async {
      _farmers = (await secureStorage.getStringList('ff_farmers'))?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _farmers;
    });
    await _safeInitAsync(() async {
      _geoLocations =
          await secureStorage.getInt('ff_geoLocations') ?? _geoLocations;
    });
    await _safeInitAsync(() async {
      _officers = await secureStorage.getInt('ff_officers') ?? _officers;
    });
    await _safeInitAsync(() async {
      _isConnected =
          await secureStorage.getBool('ff_isConnected') ?? _isConnected;
    });
    await _safeInitAsync(() async {
      _newFarmerData =
          (await secureStorage.getStringList('ff_newFarmerData'))?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _newFarmerData;
    });
    await _safeInitAsync(() async {
      _lastSyncTime = await secureStorage.read(key: 'ff_lastSyncTime') != null
          ? DateTime.fromMillisecondsSinceEpoch(
              (await secureStorage.getInt('ff_lastSyncTime'))!)
          : _lastSyncTime;
    });
    await _safeInitAsync(() async {
      _pendingPush =
          (await secureStorage.getStringList('ff_pendingPush'))?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _pendingPush;
    });
    await _safeInitAsync(() async {
      if (await secureStorage.read(key: 'ff_farmerRegistrationDraft') != null) {
        try {
          _farmerRegistrationDraft = jsonDecode(
              await secureStorage.getString('ff_farmerRegistrationDraft') ??
                  '');
        } catch (e) {
          print("Can't decode persisted json. Error: $e.");
        }
      }
    });
    await _safeInitAsync(() async {
      _authToken = await secureStorage.getString('ff_authToken') ?? _authToken;
    });
    await _safeInitAsync(() async {
      _deviceLocation =
          await secureStorage.getString('ff_deviceLocation') ?? _deviceLocation;
    });
    await _safeInitAsync(() async {
      _latitude = await secureStorage.getString('ff_latitude') ?? _latitude;
    });
    await _safeInitAsync(() async {
      _longitude = await secureStorage.getString('ff_longitude') ?? _longitude;
    });
    await _safeInitAsync(() async {
      _precipitation =
          await secureStorage.getString('ff_precipitation') ?? _precipitation;
    });
    await _safeInitAsync(() async {
      _wind = await secureStorage.getString('ff_wind') ?? _wind;
    });
    await _safeInitAsync(() async {
      _condition = await secureStorage.getString('ff_condition') ?? _condition;
    });
    await _safeInitAsync(() async {
      _provinces =
          await secureStorage.getStringList('ff_provinces') ?? _provinces;
    });
    await _safeInitAsync(() async {
      _provincesIDs = (await secureStorage.getStringList('ff_provincesIDs'))
              ?.map(int.parse)
              .toList() ??
          _provincesIDs;
    });
    await _safeInitAsync(() async {
      _myProvince =
          await secureStorage.getString('ff_myProvince') ?? _myProvince;
    });
    await _safeInitAsync(() async {
      _districts =
          await secureStorage.getStringList('ff_districts') ?? _districts;
    });
    await _safeInitAsync(() async {
      _districtsIDs = (await secureStorage.getStringList('ff_districtsIDs'))
              ?.map(int.parse)
              .toList() ??
          _districtsIDs;
    });
    await _safeInitAsync(() async {
      _temperature =
          await secureStorage.getString('ff_temperature') ?? _temperature;
    });
    await _safeInitAsync(() async {
      _humidity = await secureStorage.getString('ff_humidity') ?? _humidity;
    });
    await _safeInitAsync(() async {
      _unsyncedJSON =
          (await secureStorage.getStringList('ff_unsyncedJSON'))?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _unsyncedJSON;
    });
    await _safeInitAsync(() async {
      _currentLocation = latLngFromString(
              await secureStorage.getString('ff_currentLocation')) ??
          _currentLocation;
    });
    await _safeInitAsync(() async {
      _wardIDs = (await secureStorage.getStringList('ff_wardIDs'))
              ?.map(int.parse)
              .toList() ??
          _wardIDs;
    });
    await _safeInitAsync(() async {
      _wardNames =
          await secureStorage.getStringList('ff_wardNames') ?? _wardNames;
    });
    await _safeInitAsync(() async {
      _vetCampIDs = (await secureStorage.getStringList('ff_vetCampIDs'))
              ?.map(int.parse)
              .toList() ??
          _vetCampIDs;
    });
    await _safeInitAsync(() async {
      _vetCamps = await secureStorage.getStringList('ff_vetCamps') ?? _vetCamps;
    });
    await _safeInitAsync(() async {
      _sound = await secureStorage.getBool('ff_sound') ?? _sound;
    });
    await _safeInitAsync(() async {
      _autoSync = await secureStorage.getBool('ff_autoSync') ?? _autoSync;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  String _csrfToken = '';
  String get csrfToken => _csrfToken;
  set csrfToken(String value) {
    _csrfToken = value;
    secureStorage.setString('ff_csrfToken', value);
  }

  void deleteCsrfToken({bool resetState = false}) {
    if (resetState) {
      _csrfToken = '';
    }
    secureStorage.delete(key: 'ff_csrfToken');
  }

  String _currentPage = '';
  String get currentPage => _currentPage;
  set currentPage(String value) {
    _currentPage = value;
    secureStorage.setString('ff_currentPage', value);
  }

  void deleteCurrentPage({bool resetState = false}) {
    if (resetState) {
      _currentPage = '';
    }
    secureStorage.delete(key: 'ff_currentPage');
  }

  List<dynamic> _farmers = [];
  List<dynamic> get farmers => _farmers;
  set farmers(List<dynamic> value) {
    _farmers = value;
    secureStorage.setStringList(
        'ff_farmers', value.map((x) => jsonEncode(x)).toList());
  }

  void deleteFarmers({bool resetState = false}) {
    if (resetState) {
      _farmers = [];
    }
    secureStorage.delete(key: 'ff_farmers');
  }

  void addToFarmers(dynamic value) {
    farmers.add(value);
    secureStorage.setStringList(
        'ff_farmers', _farmers.map((x) => jsonEncode(x)).toList());
  }

  void removeFromFarmers(dynamic value) {
    farmers.remove(value);
    secureStorage.setStringList(
        'ff_farmers', _farmers.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromFarmers(int index) {
    farmers.removeAt(index);
    secureStorage.setStringList(
        'ff_farmers', _farmers.map((x) => jsonEncode(x)).toList());
  }

  void updateFarmersAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    farmers[index] = updateFn(_farmers[index]);
    secureStorage.setStringList(
        'ff_farmers', _farmers.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInFarmers(int index, dynamic value) {
    farmers.insert(index, value);
    secureStorage.setStringList(
        'ff_farmers', _farmers.map((x) => jsonEncode(x)).toList());
  }

  int _geoLocations = 0;
  int get geoLocations => _geoLocations;
  set geoLocations(int value) {
    _geoLocations = value;
    secureStorage.setInt('ff_geoLocations', value);
  }

  void deleteGeoLocations({bool resetState = false}) {
    if (resetState) {
      _geoLocations = 0;
    }
    secureStorage.delete(key: 'ff_geoLocations');
  }

  int _officers = 0;
  int get officers => _officers;
  set officers(int value) {
    _officers = value;
    secureStorage.setInt('ff_officers', value);
  }

  void deleteOfficers({bool resetState = false}) {
    if (resetState) {
      _officers = 0;
    }
    secureStorage.delete(key: 'ff_officers');
  }

  bool _isConnected = false;
  bool get isConnected => _isConnected;
  set isConnected(bool value) {
    _isConnected = value;
    secureStorage.setBool('ff_isConnected', value);
  }

  void deleteIsConnected({bool resetState = false}) {
    if (resetState) {
      _isConnected = false;
    }
    secureStorage.delete(key: 'ff_isConnected');
  }

  List<dynamic> _newFarmerData = [
    jsonDecode(
        '{\"client_id\":\"local-farmer-001\",\"first_name\":\"John\",\"middle_name\":\"Mubanga\",\"surname\":\"Banda\",\"gender\":\"Male\",\"date_of_birth\":\"1990-04-12\",\"age_group\":\"Adult\",\"farmer_type\":\"Smallholder\",\"farmer_number\":\"FR-TEST-001\",\"nrc\":\"123456/78/9\",\"phone\":\"0971110001\",\"consent_complete\":true,\"farms\":[]}'),
    jsonDecode(
        '{\"client_id\":\"local-farmer-002\",\"first_name\":\"Mary\",\"middle_name\":\"Chileshe\",\"surname\":\"Phiri\",\"gender\":\"Female\",\"date_of_birth\":\"1985-08-21\",\"age_group\":\"Adult\",\"farmer_type\":\"Smallholder\",\"farmer_number\":\"FR-TEST-002\",\"nrc\":\"234567/89/1\",\"phone\":\"0971110002\",\"consent_complete\":true,\"farms\":[]}'),
    jsonDecode(
        '{\"client_id\":\"local-farmer-003\",\"first_name\":\"Peter\",\"middle_name\":\"\",\"surname\":\"Zulu\",\"gender\":\"Male\",\"date_of_birth\":\"1978-11-05\",\"age_group\":\"Adult\",\"farmer_type\":\"Commercial\",\"farmer_number\":\"FR-TEST-003\",\"nrc\":\"345678/90/2\",\"phone\":\"0971110003\",\"consent_complete\":true,\"farms\":[]}')
  ];
  List<dynamic> get newFarmerData => _newFarmerData;
  set newFarmerData(List<dynamic> value) {
    _newFarmerData = value;
    secureStorage.setStringList(
        'ff_newFarmerData', value.map((x) => jsonEncode(x)).toList());
  }

  void deleteNewFarmerData({bool resetState = false}) {
    if (resetState) {
      _newFarmerData = [];
    }
    secureStorage.delete(key: 'ff_newFarmerData');
  }

  void addToNewFarmerData(dynamic value) {
    newFarmerData.add(value);
    secureStorage.setStringList(
        'ff_newFarmerData', _newFarmerData.map((x) => jsonEncode(x)).toList());
  }

  void removeFromNewFarmerData(dynamic value) {
    newFarmerData.remove(value);
    secureStorage.setStringList(
        'ff_newFarmerData', _newFarmerData.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromNewFarmerData(int index) {
    newFarmerData.removeAt(index);
    secureStorage.setStringList(
        'ff_newFarmerData', _newFarmerData.map((x) => jsonEncode(x)).toList());
  }

  void updateNewFarmerDataAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    newFarmerData[index] = updateFn(_newFarmerData[index]);
    secureStorage.setStringList(
        'ff_newFarmerData', _newFarmerData.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInNewFarmerData(int index, dynamic value) {
    newFarmerData.insert(index, value);
    secureStorage.setStringList(
        'ff_newFarmerData', _newFarmerData.map((x) => jsonEncode(x)).toList());
  }

  DateTime? _lastSyncTime;
  DateTime? get lastSyncTime => _lastSyncTime;
  set lastSyncTime(DateTime? value) {
    _lastSyncTime = value;
    value != null
        ? secureStorage.setInt('ff_lastSyncTime', value.millisecondsSinceEpoch)
        : secureStorage.remove('ff_lastSyncTime');
  }

  void deleteLastSyncTime({bool resetState = false}) {
    if (resetState) {
      _lastSyncTime = null;
    }
    secureStorage.delete(key: 'ff_lastSyncTime');
  }

  int _synced = 0;
  int get synced => _synced;
  set synced(int value) {
    _synced = value;
  }

  int _unsynced = 0;
  int get unsynced => _unsynced;
  set unsynced(int value) {
    _unsynced = value;
  }

  List<dynamic> _pendingPush = [];
  List<dynamic> get pendingPush => _pendingPush;
  set pendingPush(List<dynamic> value) {
    _pendingPush = value;
    secureStorage.setStringList(
        'ff_pendingPush', value.map((x) => jsonEncode(x)).toList());
  }

  void deletePendingPush({bool resetState = false}) {
    if (resetState) {
      _pendingPush = [];
    }
    secureStorage.delete(key: 'ff_pendingPush');
  }

  void addToPendingPush(dynamic value) {
    pendingPush.add(value);
    secureStorage.setStringList(
        'ff_pendingPush', _pendingPush.map((x) => jsonEncode(x)).toList());
  }

  void removeFromPendingPush(dynamic value) {
    pendingPush.remove(value);
    secureStorage.setStringList(
        'ff_pendingPush', _pendingPush.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromPendingPush(int index) {
    pendingPush.removeAt(index);
    secureStorage.setStringList(
        'ff_pendingPush', _pendingPush.map((x) => jsonEncode(x)).toList());
  }

  void updatePendingPushAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    pendingPush[index] = updateFn(_pendingPush[index]);
    secureStorage.setStringList(
        'ff_pendingPush', _pendingPush.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInPendingPush(int index, dynamic value) {
    pendingPush.insert(index, value);
    secureStorage.setStringList(
        'ff_pendingPush', _pendingPush.map((x) => jsonEncode(x)).toList());
  }

  /// App state farmerRegistrationDraft
  dynamic _farmerRegistrationDraft;
  dynamic get farmerRegistrationDraft => _farmerRegistrationDraft;
  set farmerRegistrationDraft(dynamic value) {
    _farmerRegistrationDraft = value;
    secureStorage.setString('ff_farmerRegistrationDraft', jsonEncode(value));
  }

  void deleteFarmerRegistrationDraft({bool resetState = false}) {
    if (resetState) {
      _farmerRegistrationDraft = null;
    }
    secureStorage.delete(key: 'ff_farmerRegistrationDraft');
  }

  /// App state authToken
  String _authToken = '';
  String get authToken => _authToken;
  set authToken(String value) {
    _authToken = value;
    secureStorage.setString('ff_authToken', value);
  }

  void deleteAuthToken({bool resetState = false}) {
    if (resetState) {
      _authToken = '';
    }
    secureStorage.delete(key: 'ff_authToken');
  }

  String _deviceLocation = '';
  String get deviceLocation => _deviceLocation;
  set deviceLocation(String value) {
    _deviceLocation = value;
    secureStorage.setString('ff_deviceLocation', value);
  }

  void deleteDeviceLocation({bool resetState = false}) {
    if (resetState) {
      _deviceLocation = '';
    }
    secureStorage.delete(key: 'ff_deviceLocation');
  }

  String _latitude = '';
  String get latitude => _latitude;
  set latitude(String value) {
    _latitude = value;
    secureStorage.setString('ff_latitude', value);
  }

  void deleteLatitude({bool resetState = false}) {
    if (resetState) {
      _latitude = '';
    }
    secureStorage.delete(key: 'ff_latitude');
  }

  String _longitude = '';
  String get longitude => _longitude;
  set longitude(String value) {
    _longitude = value;
    secureStorage.setString('ff_longitude', value);
  }

  void deleteLongitude({bool resetState = false}) {
    if (resetState) {
      _longitude = '';
    }
    secureStorage.delete(key: 'ff_longitude');
  }

  String _precipitation = '';
  String get precipitation => _precipitation;
  set precipitation(String value) {
    _precipitation = value;
    secureStorage.setString('ff_precipitation', value);
  }

  void deletePrecipitation({bool resetState = false}) {
    if (resetState) {
      _precipitation = '';
    }
    secureStorage.delete(key: 'ff_precipitation');
  }

  String _wind = '';
  String get wind => _wind;
  set wind(String value) {
    _wind = value;
    secureStorage.setString('ff_wind', value);
  }

  void deleteWind({bool resetState = false}) {
    if (resetState) {
      _wind = '';
    }
    secureStorage.delete(key: 'ff_wind');
  }

  String _condition = '';
  String get condition => _condition;
  set condition(String value) {
    _condition = value;
    secureStorage.setString('ff_condition', value);
  }

  void deleteCondition({bool resetState = false}) {
    if (resetState) {
      _condition = '';
    }
    secureStorage.delete(key: 'ff_condition');
  }

  List<String> _provinces = [
    'Central',
    'Copperbelt',
    'Eastern',
    'Luapula',
    'Lusaka',
    'Muchinga',
    'Northern',
    'Northwestern',
    'Southern',
    'Western'
  ];
  List<String> get provinces => _provinces;
  set provinces(List<String> value) {
    _provinces = value;
    secureStorage.setStringList('ff_provinces', value);
  }

  void deleteProvinces({bool resetState = false}) {
    if (resetState) {
      _provinces = [];
    }
    secureStorage.delete(key: 'ff_provinces');
  }

  void addToProvinces(String value) {
    provinces.add(value);
    secureStorage.setStringList('ff_provinces', _provinces);
  }

  void removeFromProvinces(String value) {
    provinces.remove(value);
    secureStorage.setStringList('ff_provinces', _provinces);
  }

  void removeAtIndexFromProvinces(int index) {
    provinces.removeAt(index);
    secureStorage.setStringList('ff_provinces', _provinces);
  }

  void updateProvincesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    provinces[index] = updateFn(_provinces[index]);
    secureStorage.setStringList('ff_provinces', _provinces);
  }

  void insertAtIndexInProvinces(int index, String value) {
    provinces.insert(index, value);
    secureStorage.setStringList('ff_provinces', _provinces);
  }

  List<int> _provincesIDs = [1, 10, 2, 3, 4, 5, 6, 7, 8, 9];
  List<int> get provincesIDs => _provincesIDs;
  set provincesIDs(List<int> value) {
    _provincesIDs = value;
    secureStorage.setStringList(
        'ff_provincesIDs', value.map((x) => x.toString()).toList());
  }

  void deleteProvincesIDs({bool resetState = false}) {
    if (resetState) {
      _provincesIDs = [];
    }
    secureStorage.delete(key: 'ff_provincesIDs');
  }

  void addToProvincesIDs(int value) {
    provincesIDs.add(value);
    secureStorage.setStringList(
        'ff_provincesIDs', _provincesIDs.map((x) => x.toString()).toList());
  }

  void removeFromProvincesIDs(int value) {
    provincesIDs.remove(value);
    secureStorage.setStringList(
        'ff_provincesIDs', _provincesIDs.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromProvincesIDs(int index) {
    provincesIDs.removeAt(index);
    secureStorage.setStringList(
        'ff_provincesIDs', _provincesIDs.map((x) => x.toString()).toList());
  }

  void updateProvincesIDsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    provincesIDs[index] = updateFn(_provincesIDs[index]);
    secureStorage.setStringList(
        'ff_provincesIDs', _provincesIDs.map((x) => x.toString()).toList());
  }

  void insertAtIndexInProvincesIDs(int index, int value) {
    provincesIDs.insert(index, value);
    secureStorage.setStringList(
        'ff_provincesIDs', _provincesIDs.map((x) => x.toString()).toList());
  }

  String _myProvince = '';
  String get myProvince => _myProvince;
  set myProvince(String value) {
    _myProvince = value;
    secureStorage.setString('ff_myProvince', value);
  }

  void deleteMyProvince({bool resetState = false}) {
    if (resetState) {
      _myProvince = '';
    }
    secureStorage.delete(key: 'ff_myProvince');
  }

  List<String> _districts = [];
  List<String> get districts => _districts;
  set districts(List<String> value) {
    _districts = value;
    secureStorage.setStringList('ff_districts', value);
  }

  void deleteDistricts({bool resetState = false}) {
    if (resetState) {
      _districts = [];
    }
    secureStorage.delete(key: 'ff_districts');
  }

  void addToDistricts(String value) {
    districts.add(value);
    secureStorage.setStringList('ff_districts', _districts);
  }

  void removeFromDistricts(String value) {
    districts.remove(value);
    secureStorage.setStringList('ff_districts', _districts);
  }

  void removeAtIndexFromDistricts(int index) {
    districts.removeAt(index);
    secureStorage.setStringList('ff_districts', _districts);
  }

  void updateDistrictsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    districts[index] = updateFn(_districts[index]);
    secureStorage.setStringList('ff_districts', _districts);
  }

  void insertAtIndexInDistricts(int index, String value) {
    districts.insert(index, value);
    secureStorage.setStringList('ff_districts', _districts);
  }

  List<int> _districtsIDs = [];
  List<int> get districtsIDs => _districtsIDs;
  set districtsIDs(List<int> value) {
    _districtsIDs = value;
    secureStorage.setStringList(
        'ff_districtsIDs', value.map((x) => x.toString()).toList());
  }

  void deleteDistrictsIDs({bool resetState = false}) {
    if (resetState) {
      _districtsIDs = [];
    }
    secureStorage.delete(key: 'ff_districtsIDs');
  }

  void addToDistrictsIDs(int value) {
    districtsIDs.add(value);
    secureStorage.setStringList(
        'ff_districtsIDs', _districtsIDs.map((x) => x.toString()).toList());
  }

  void removeFromDistrictsIDs(int value) {
    districtsIDs.remove(value);
    secureStorage.setStringList(
        'ff_districtsIDs', _districtsIDs.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromDistrictsIDs(int index) {
    districtsIDs.removeAt(index);
    secureStorage.setStringList(
        'ff_districtsIDs', _districtsIDs.map((x) => x.toString()).toList());
  }

  void updateDistrictsIDsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    districtsIDs[index] = updateFn(_districtsIDs[index]);
    secureStorage.setStringList(
        'ff_districtsIDs', _districtsIDs.map((x) => x.toString()).toList());
  }

  void insertAtIndexInDistrictsIDs(int index, int value) {
    districtsIDs.insert(index, value);
    secureStorage.setStringList(
        'ff_districtsIDs', _districtsIDs.map((x) => x.toString()).toList());
  }

  String _temperature = '';
  String get temperature => _temperature;
  set temperature(String value) {
    _temperature = value;
    secureStorage.setString('ff_temperature', value);
  }

  void deleteTemperature({bool resetState = false}) {
    if (resetState) {
      _temperature = '';
    }
    secureStorage.delete(key: 'ff_temperature');
  }

  String _humidity = '';
  String get humidity => _humidity;
  set humidity(String value) {
    _humidity = value;
    secureStorage.setString('ff_humidity', value);
  }

  void deleteHumidity({bool resetState = false}) {
    if (resetState) {
      _humidity = '';
    }
    secureStorage.delete(key: 'ff_humidity');
  }

  List<dynamic> _unsyncedJSON = [];
  List<dynamic> get unsyncedJSON => _unsyncedJSON;
  set unsyncedJSON(List<dynamic> value) {
    _unsyncedJSON = value;
    secureStorage.setStringList(
        'ff_unsyncedJSON', value.map((x) => jsonEncode(x)).toList());
  }

  void deleteUnsyncedJSON({bool resetState = false}) {
    if (resetState) {
      _unsyncedJSON = [];
    }
    secureStorage.delete(key: 'ff_unsyncedJSON');
  }

  void addToUnsyncedJSON(dynamic value) {
    unsyncedJSON.add(value);
    secureStorage.setStringList(
        'ff_unsyncedJSON', _unsyncedJSON.map((x) => jsonEncode(x)).toList());
  }

  void removeFromUnsyncedJSON(dynamic value) {
    unsyncedJSON.remove(value);
    secureStorage.setStringList(
        'ff_unsyncedJSON', _unsyncedJSON.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromUnsyncedJSON(int index) {
    unsyncedJSON.removeAt(index);
    secureStorage.setStringList(
        'ff_unsyncedJSON', _unsyncedJSON.map((x) => jsonEncode(x)).toList());
  }

  void updateUnsyncedJSONAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    unsyncedJSON[index] = updateFn(_unsyncedJSON[index]);
    secureStorage.setStringList(
        'ff_unsyncedJSON', _unsyncedJSON.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInUnsyncedJSON(int index, dynamic value) {
    unsyncedJSON.insert(index, value);
    secureStorage.setStringList(
        'ff_unsyncedJSON', _unsyncedJSON.map((x) => jsonEncode(x)).toList());
  }

  LatLng? _currentLocation;
  LatLng? get currentLocation => _currentLocation;
  set currentLocation(LatLng? value) {
    _currentLocation = value;
    value != null
        ? secureStorage.setString('ff_currentLocation', value.serialize())
        : secureStorage.remove('ff_currentLocation');
  }

  void deleteCurrentLocation({bool resetState = false}) {
    if (resetState) {
      _currentLocation = null;
    }
    secureStorage.delete(key: 'ff_currentLocation');
  }

  List<int> _wardIDs = [123];
  List<int> get wardIDs => _wardIDs;
  set wardIDs(List<int> value) {
    _wardIDs = value;
    secureStorage.setStringList(
        'ff_wardIDs', value.map((x) => x.toString()).toList());
  }

  void deleteWardIDs({bool resetState = false}) {
    if (resetState) {
      _wardIDs = [];
    }
    secureStorage.delete(key: 'ff_wardIDs');
  }

  void addToWardIDs(int value) {
    wardIDs.add(value);
    secureStorage.setStringList(
        'ff_wardIDs', _wardIDs.map((x) => x.toString()).toList());
  }

  void removeFromWardIDs(int value) {
    wardIDs.remove(value);
    secureStorage.setStringList(
        'ff_wardIDs', _wardIDs.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromWardIDs(int index) {
    wardIDs.removeAt(index);
    secureStorage.setStringList(
        'ff_wardIDs', _wardIDs.map((x) => x.toString()).toList());
  }

  void updateWardIDsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    wardIDs[index] = updateFn(_wardIDs[index]);
    secureStorage.setStringList(
        'ff_wardIDs', _wardIDs.map((x) => x.toString()).toList());
  }

  void insertAtIndexInWardIDs(int index, int value) {
    wardIDs.insert(index, value);
    secureStorage.setStringList(
        'ff_wardIDs', _wardIDs.map((x) => x.toString()).toList());
  }

  List<String> _wardNames = ['Nangoma'];
  List<String> get wardNames => _wardNames;
  set wardNames(List<String> value) {
    _wardNames = value;
    secureStorage.setStringList('ff_wardNames', value);
  }

  void deleteWardNames({bool resetState = false}) {
    if (resetState) {
      _wardNames = [];
    }
    secureStorage.delete(key: 'ff_wardNames');
  }

  void addToWardNames(String value) {
    wardNames.add(value);
    secureStorage.setStringList('ff_wardNames', _wardNames);
  }

  void removeFromWardNames(String value) {
    wardNames.remove(value);
    secureStorage.setStringList('ff_wardNames', _wardNames);
  }

  void removeAtIndexFromWardNames(int index) {
    wardNames.removeAt(index);
    secureStorage.setStringList('ff_wardNames', _wardNames);
  }

  void updateWardNamesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    wardNames[index] = updateFn(_wardNames[index]);
    secureStorage.setStringList('ff_wardNames', _wardNames);
  }

  void insertAtIndexInWardNames(int index, String value) {
    wardNames.insert(index, value);
    secureStorage.setStringList('ff_wardNames', _wardNames);
  }

  List<int> _vetCampIDs = [8, 10, 11];
  List<int> get vetCampIDs => _vetCampIDs;
  set vetCampIDs(List<int> value) {
    _vetCampIDs = value;
    secureStorage.setStringList(
        'ff_vetCampIDs', value.map((x) => x.toString()).toList());
  }

  void deleteVetCampIDs({bool resetState = false}) {
    if (resetState) {
      _vetCampIDs = [];
    }
    secureStorage.delete(key: 'ff_vetCampIDs');
  }

  void addToVetCampIDs(int value) {
    vetCampIDs.add(value);
    secureStorage.setStringList(
        'ff_vetCampIDs', _vetCampIDs.map((x) => x.toString()).toList());
  }

  void removeFromVetCampIDs(int value) {
    vetCampIDs.remove(value);
    secureStorage.setStringList(
        'ff_vetCampIDs', _vetCampIDs.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromVetCampIDs(int index) {
    vetCampIDs.removeAt(index);
    secureStorage.setStringList(
        'ff_vetCampIDs', _vetCampIDs.map((x) => x.toString()).toList());
  }

  void updateVetCampIDsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    vetCampIDs[index] = updateFn(_vetCampIDs[index]);
    secureStorage.setStringList(
        'ff_vetCampIDs', _vetCampIDs.map((x) => x.toString()).toList());
  }

  void insertAtIndexInVetCampIDs(int index, int value) {
    vetCampIDs.insert(index, value);
    secureStorage.setStringList(
        'ff_vetCampIDs', _vetCampIDs.map((x) => x.toString()).toList());
  }

  List<String> _vetCamps = ['Keembe Central', 'Makoka', 'Mboshya'];
  List<String> get vetCamps => _vetCamps;
  set vetCamps(List<String> value) {
    _vetCamps = value;
    secureStorage.setStringList('ff_vetCamps', value);
  }

  void deleteVetCamps({bool resetState = false}) {
    if (resetState) {
      _vetCamps = [];
    }
    secureStorage.delete(key: 'ff_vetCamps');
  }

  void addToVetCamps(String value) {
    vetCamps.add(value);
    secureStorage.setStringList('ff_vetCamps', _vetCamps);
  }

  void removeFromVetCamps(String value) {
    vetCamps.remove(value);
    secureStorage.setStringList('ff_vetCamps', _vetCamps);
  }

  void removeAtIndexFromVetCamps(int index) {
    vetCamps.removeAt(index);
    secureStorage.setStringList('ff_vetCamps', _vetCamps);
  }

  void updateVetCampsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    vetCamps[index] = updateFn(_vetCamps[index]);
    secureStorage.setStringList('ff_vetCamps', _vetCamps);
  }

  void insertAtIndexInVetCamps(int index, String value) {
    vetCamps.insert(index, value);
    secureStorage.setStringList('ff_vetCamps', _vetCamps);
  }

  List<dynamic> _farms = [];
  List<dynamic> get farms => _farms;
  set farms(List<dynamic> value) {
    _farms = value;
  }

  void addToFarms(dynamic value) {
    farms.add(value);
  }

  void removeFromFarms(dynamic value) {
    farms.remove(value);
  }

  void removeAtIndexFromFarms(int index) {
    farms.removeAt(index);
  }

  void updateFarmsAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    farms[index] = updateFn(_farms[index]);
  }

  void insertAtIndexInFarms(int index, dynamic value) {
    farms.insert(index, value);
  }

  bool _sound = false;
  bool get sound => _sound;
  set sound(bool value) {
    _sound = value;
    secureStorage.setBool('ff_sound', value);
  }

  void deleteSound({bool resetState = false}) {
    if (resetState) {
      _sound = false;
    }
    secureStorage.delete(key: 'ff_sound');
  }

  bool _autoSync = false;
  bool get autoSync => _autoSync;
  set autoSync(bool value) {
    _autoSync = value;
    secureStorage.setBool('ff_autoSync', value);
  }

  void deleteAutoSync({bool resetState = false}) {
    if (resetState) {
      _autoSync = false;
    }
    secureStorage.delete(key: 'ff_autoSync');
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async {
    final value = await read(key: key);
    return value == null ? null : value == 'true';
  }

  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        // Lists are stored as JSON. Older versions stored CSV, which never
        // starts with `["` because CSV quotes any field containing a quote.
        if (result == '[]' || result.startsWith('["')) {
          return (jsonDecode(result) as List).map((e) => e.toString()).toList();
        }
        return const CsvToListConverter(shouldParseNumbers: false)
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: jsonEncode(value));
}

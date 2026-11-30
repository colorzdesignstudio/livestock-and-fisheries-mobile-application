import 'package:rxdart/rxdart.dart';

import '/backend/schema/structs/index.dart';
import 'custom_auth_manager.dart';

class LivestockAndFarmersSystemAuthUser {
  LivestockAndFarmersSystemAuthUser({
    required this.loggedIn,
    this.uid,
    this.userData,
  });

  bool loggedIn;
  String? uid;
  UserInformationStruct? userData;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<LivestockAndFarmersSystemAuthUser>
    livestockAndFarmersSystemAuthUserSubject =
    BehaviorSubject.seeded(LivestockAndFarmersSystemAuthUser(loggedIn: false));
Stream<LivestockAndFarmersSystemAuthUser>
    livestockAndFarmersSystemAuthUserStream() =>
        livestockAndFarmersSystemAuthUserSubject
            .asBroadcastStream()
            .map((user) => currentUser = user);

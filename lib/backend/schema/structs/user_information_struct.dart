// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserInformationStruct extends BaseStruct {
  UserInformationStruct({
    int? id,
    String? username,
    String? firstName,
    String? lastName,
    String? fullName,
    String? email,
    bool? isStaff,
    bool? isSuperuser,
  })  : _id = id,
        _username = username,
        _firstName = firstName,
        _lastName = lastName,
        _fullName = fullName,
        _email = email,
        _isStaff = isStaff,
        _isSuperuser = isSuperuser;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "username" field.
  String? _username;
  String get username => _username ?? '';
  set username(String? val) => _username = val;

  bool hasUsername() => _username != null;

  // "first_name" field.
  String? _firstName;
  String get firstName => _firstName ?? '';
  set firstName(String? val) => _firstName = val;

  bool hasFirstName() => _firstName != null;

  // "last_name" field.
  String? _lastName;
  String get lastName => _lastName ?? '';
  set lastName(String? val) => _lastName = val;

  bool hasLastName() => _lastName != null;

  // "full_name" field.
  String? _fullName;
  String get fullName => _fullName ?? '';
  set fullName(String? val) => _fullName = val;

  bool hasFullName() => _fullName != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  set email(String? val) => _email = val;

  bool hasEmail() => _email != null;

  // "is_staff" field.
  bool? _isStaff;
  bool get isStaff => _isStaff ?? false;
  set isStaff(bool? val) => _isStaff = val;

  bool hasIsStaff() => _isStaff != null;

  // "is_superuser" field.
  bool? _isSuperuser;
  bool get isSuperuser => _isSuperuser ?? false;
  set isSuperuser(bool? val) => _isSuperuser = val;

  bool hasIsSuperuser() => _isSuperuser != null;

  static UserInformationStruct fromMap(Map<String, dynamic> data) =>
      UserInformationStruct(
        id: castToType<int>(data['id']),
        username: data['username'] as String?,
        firstName: data['first_name'] as String?,
        lastName: data['last_name'] as String?,
        fullName: data['full_name'] as String?,
        email: data['email'] as String?,
        isStaff: data['is_staff'] as bool?,
        isSuperuser: data['is_superuser'] as bool?,
      );

  static UserInformationStruct? maybeFromMap(dynamic data) => data is Map
      ? UserInformationStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'username': _username,
        'first_name': _firstName,
        'last_name': _lastName,
        'full_name': _fullName,
        'email': _email,
        'is_staff': _isStaff,
        'is_superuser': _isSuperuser,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'username': serializeParam(
          _username,
          ParamType.String,
        ),
        'first_name': serializeParam(
          _firstName,
          ParamType.String,
        ),
        'last_name': serializeParam(
          _lastName,
          ParamType.String,
        ),
        'full_name': serializeParam(
          _fullName,
          ParamType.String,
        ),
        'email': serializeParam(
          _email,
          ParamType.String,
        ),
        'is_staff': serializeParam(
          _isStaff,
          ParamType.bool,
        ),
        'is_superuser': serializeParam(
          _isSuperuser,
          ParamType.bool,
        ),
      }.withoutNulls;

  static UserInformationStruct fromSerializableMap(Map<String, dynamic> data) =>
      UserInformationStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        username: deserializeParam(
          data['username'],
          ParamType.String,
          false,
        ),
        firstName: deserializeParam(
          data['first_name'],
          ParamType.String,
          false,
        ),
        lastName: deserializeParam(
          data['last_name'],
          ParamType.String,
          false,
        ),
        fullName: deserializeParam(
          data['full_name'],
          ParamType.String,
          false,
        ),
        email: deserializeParam(
          data['email'],
          ParamType.String,
          false,
        ),
        isStaff: deserializeParam(
          data['is_staff'],
          ParamType.bool,
          false,
        ),
        isSuperuser: deserializeParam(
          data['is_superuser'],
          ParamType.bool,
          false,
        ),
      );

  @override
  String toString() => 'UserInformationStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UserInformationStruct &&
        id == other.id &&
        username == other.username &&
        firstName == other.firstName &&
        lastName == other.lastName &&
        fullName == other.fullName &&
        email == other.email &&
        isStaff == other.isStaff &&
        isSuperuser == other.isSuperuser;
  }

  @override
  int get hashCode => const ListEquality().hash([
        id,
        username,
        firstName,
        lastName,
        fullName,
        email,
        isStaff,
        isSuperuser
      ]);
}

UserInformationStruct createUserInformationStruct({
  int? id,
  String? username,
  String? firstName,
  String? lastName,
  String? fullName,
  String? email,
  bool? isStaff,
  bool? isSuperuser,
}) =>
    UserInformationStruct(
      id: id,
      username: username,
      firstName: firstName,
      lastName: lastName,
      fullName: fullName,
      email: email,
      isStaff: isStaff,
      isSuperuser: isSuperuser,
    );

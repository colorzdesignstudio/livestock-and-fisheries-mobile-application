// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class OtpRequestSchemaRequestStruct extends BaseStruct {
  OtpRequestSchemaRequestStruct({
    String? phone,
    String? code,
  })  : _phone = phone,
        _code = code;

  // "phone" field.
  String? _phone;
  String get phone => _phone ?? '';
  set phone(String? val) => _phone = val;

  bool hasPhone() => _phone != null;

  // "code" field.
  String? _code;
  String get code => _code ?? '';
  set code(String? val) => _code = val;

  bool hasCode() => _code != null;

  static OtpRequestSchemaRequestStruct fromMap(Map<String, dynamic> data) =>
      OtpRequestSchemaRequestStruct(
        phone: data['phone'] as String?,
        code: data['code'] as String?,
      );

  static OtpRequestSchemaRequestStruct? maybeFromMap(dynamic data) =>
      data is Map
          ? OtpRequestSchemaRequestStruct.fromMap(data.cast<String, dynamic>())
          : null;

  Map<String, dynamic> toMap() => {
        'phone': _phone,
        'code': _code,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'phone': serializeParam(
          _phone,
          ParamType.String,
        ),
        'code': serializeParam(
          _code,
          ParamType.String,
        ),
      }.withoutNulls;

  static OtpRequestSchemaRequestStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      OtpRequestSchemaRequestStruct(
        phone: deserializeParam(
          data['phone'],
          ParamType.String,
          false,
        ),
        code: deserializeParam(
          data['code'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'OtpRequestSchemaRequestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is OtpRequestSchemaRequestStruct &&
        phone == other.phone &&
        code == other.code;
  }

  @override
  int get hashCode => const ListEquality().hash([phone, code]);
}

OtpRequestSchemaRequestStruct createOtpRequestSchemaRequestStruct({
  String? phone,
  String? code,
}) =>
    OtpRequestSchemaRequestStruct(
      phone: phone,
      code: code,
    );

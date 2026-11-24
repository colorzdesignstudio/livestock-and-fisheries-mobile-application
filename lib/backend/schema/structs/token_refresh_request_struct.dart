// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TokenRefreshRequestStruct extends BaseStruct {
  TokenRefreshRequestStruct({
    /// Required.
    String? refresh,
  }) : _refresh = refresh;

  // "refresh" field.
  String? _refresh;
  String get refresh => _refresh ?? '';
  set refresh(String? val) => _refresh = val;

  bool hasRefresh() => _refresh != null;

  static TokenRefreshRequestStruct fromMap(Map<String, dynamic> data) =>
      TokenRefreshRequestStruct(
        refresh: data['refresh'] as String?,
      );

  static TokenRefreshRequestStruct? maybeFromMap(dynamic data) => data is Map
      ? TokenRefreshRequestStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'refresh': _refresh,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'refresh': serializeParam(
          _refresh,
          ParamType.String,
        ),
      }.withoutNulls;

  static TokenRefreshRequestStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      TokenRefreshRequestStruct(
        refresh: deserializeParam(
          data['refresh'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'TokenRefreshRequestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is TokenRefreshRequestStruct && refresh == other.refresh;
  }

  @override
  int get hashCode => const ListEquality().hash([refresh]);
}

TokenRefreshRequestStruct createTokenRefreshRequestStruct({
  String? refresh,
}) =>
    TokenRefreshRequestStruct(
      refresh: refresh,
    );

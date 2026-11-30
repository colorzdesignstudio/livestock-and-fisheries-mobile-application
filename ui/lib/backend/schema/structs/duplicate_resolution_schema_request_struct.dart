// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DuplicateResolutionSchemaRequestStruct extends BaseStruct {
  DuplicateResolutionSchemaRequestStruct({
    /// Required.
    String? resolution,
    String? reason,
  })  : _resolution = resolution,
        _reason = reason;

  // "resolution" field.
  String? _resolution;
  String get resolution => _resolution ?? '';
  set resolution(String? val) => _resolution = val;

  bool hasResolution() => _resolution != null;

  // "reason" field.
  String? _reason;
  String get reason => _reason ?? '';
  set reason(String? val) => _reason = val;

  bool hasReason() => _reason != null;

  static DuplicateResolutionSchemaRequestStruct fromMap(
          Map<String, dynamic> data) =>
      DuplicateResolutionSchemaRequestStruct(
        resolution: data['resolution'] as String?,
        reason: data['reason'] as String?,
      );

  static DuplicateResolutionSchemaRequestStruct? maybeFromMap(dynamic data) =>
      data is Map
          ? DuplicateResolutionSchemaRequestStruct.fromMap(
              data.cast<String, dynamic>())
          : null;

  Map<String, dynamic> toMap() => {
        'resolution': _resolution,
        'reason': _reason,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'resolution': serializeParam(
          _resolution,
          ParamType.String,
        ),
        'reason': serializeParam(
          _reason,
          ParamType.String,
        ),
      }.withoutNulls;

  static DuplicateResolutionSchemaRequestStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      DuplicateResolutionSchemaRequestStruct(
        resolution: deserializeParam(
          data['resolution'],
          ParamType.String,
          false,
        ),
        reason: deserializeParam(
          data['reason'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'DuplicateResolutionSchemaRequestStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is DuplicateResolutionSchemaRequestStruct &&
        resolution == other.resolution &&
        reason == other.reason;
  }

  @override
  int get hashCode => const ListEquality().hash([resolution, reason]);
}

DuplicateResolutionSchemaRequestStruct
    createDuplicateResolutionSchemaRequestStruct({
  String? resolution,
  String? reason,
}) =>
        DuplicateResolutionSchemaRequestStruct(
          resolution: resolution,
          reason: reason,
        );

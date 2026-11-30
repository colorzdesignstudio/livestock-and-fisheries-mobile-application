import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Farmers Group Code

class FarmersGroup {
  static String getBaseUrl({
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) =>
      'https://pastime-husband-enduring.ngrok-free.dev/api';
  static Map<String, String> headers = {
    'Content-Type': 'application/json',
    'X-CSRFToken': '[csrfToken]',
    'Accept': 'application/json',
    'ngrok-skip-browser-warning': 'true',
    'Authorization': 'Bearer [jwt]',
  };
  static GetFarmersCall getFarmersCall = GetFarmersCall();
  static GetFarmersLookupCall getFarmersLookupCall = GetFarmersLookupCall();
  static GetFarmersUIDCall getFarmersUIDCall = GetFarmersUIDCall();
  static EditFarmerCall editFarmerCall = EditFarmerCall();
  static AddFarmerCall addFarmerCall = AddFarmerCall();
  static AddFarmersBULKCall addFarmersBULKCall = AddFarmersBULKCall();
  static DeleteFarmerCall deleteFarmerCall = DeleteFarmerCall();
  static GetFarmerHistoryCall getFarmerHistoryCall = GetFarmerHistoryCall();
}

class GetFarmersCall {
  Future<ApiCallResponse> call({
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);

    return ApiManager.instance.makeApiCall(
      callName: 'Get Farmers',
      apiUrl: '${baseUrl}/farmers/',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  List? resultsData(dynamic response) => getJsonField(
        response,
        r'''$.results[:]''',
        true,
      ) as List?;
  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
}

class GetFarmersLookupCall {
  Future<ApiCallResponse> call({
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);

    return ApiManager.instance.makeApiCall(
      callName: 'Get Farmers Lookup',
      apiUrl: '${baseUrl}/lookup/',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {
        'nrc': nrc,
        'phone': phone,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? farmerUID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer.uuid''',
      ));
  bool? found(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.found''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? outcome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.outcome''',
      ));
}

class GetFarmersUIDCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);

    return ApiManager.instance.makeApiCall(
      callName: 'Get Farmers UID',
      apiUrl: '${baseUrl}/farmers/${uuid}/',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.surname''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.gender''',
      ));
  String? ageGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.age_group''',
      ));
  String? farmerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.farmer_type''',
      ));
  String? farmerNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.farmer_number''',
      ));
  String? nrc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.nrc''',
      ));
  String? village(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.village''',
      ));
  String? farmerGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.farmer_group''',
      ));
  int? homeVetCampID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.home_vet_camp''',
      ));
  int? wardID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.ward''',
      ));
  bool? consentComplete(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.data.consent_complete''',
      ));
  bool? phoneVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.data.phone_verified''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.status''',
      ));
  int? capturedBy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.captured_by''',
      ));
  int? duplicatesOpen(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.data.duplicates_open''',
      ));
  List? farms(dynamic response) => getJsonField(
        response,
        r'''$.data.farms''',
        true,
      ) as List?;
  String? maskedNRC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.identity.nrc''',
      ));
  String? uuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.uuid''',
      ));
  String? phoneNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.phone''',
      ));
  String? middleName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.middle_name''',
      ));
  String? dob(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.data.date_of_birth''',
      ));
  dynamic data(dynamic response) => getJsonField(
        response,
        r'''$.data''',
      );
  bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
}

class EditFarmerCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);
    final ffApiRequestBody = '''
{
  "first_name": ${firstName == null ? 'null' : '"${escapeStringForJson(firstName)}"'},
  "middle_name": ${middleName == null ? 'null' : '"${escapeStringForJson(middleName)}"'},
  "surname": ${surname == null ? 'null' : '"${escapeStringForJson(surname)}"'},
  "gender": ${gender == null ? 'null' : '"${escapeStringForJson(gender)}"'},
  "date_of_birth": ${dateOfBirth == null ? 'null' : '"${escapeStringForJson(dateOfBirth)}"'},
  "age_group": ${ageGroup == null ? 'null' : '"${escapeStringForJson(ageGroup)}"'},
  "farmer_type": ${farmerType == null ? 'null' : '"${escapeStringForJson(farmerType)}"'},
  "farmer_number": ${farmerNumber == null ? 'null' : '"${escapeStringForJson(farmerNumber)}"'},
  "nrc": ${nrc == null ? 'null' : '"${escapeStringForJson(nrc)}"'},
  "phone": ${phone == null ? 'null' : '"${escapeStringForJson(phone)}"'},
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "village": ${village == null ? 'null' : '"${escapeStringForJson(village)}"'},
  "household_head_name": ${householdHeadName == null ? 'null' : '"${escapeStringForJson(householdHeadName)}"'},
  "farmer_group": ${farmerGroup == null ? 'null' : '"${escapeStringForJson(farmerGroup)}"'},
  "home_vet_camp": ${homeVetCamp == null ? 'null' : '"${homeVetCamp}"'},
  "ward": ${ward == null ? 'null' : '"${ward}"'},
  "chief": ${chief == null ? 'null' : '"${chief}"'},
  "consent_complete": ${consentComplete == null ? 'null' : '"${consentComplete}"'},
  "phone_verified": ${phoneVerified == null ? 'null' : '"${phoneVerified}"'},
  "return_reason": ${returnReason == null ? 'null' : '"${escapeStringForJson(returnReason)}"'},
  "farms": ${farms}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Edit Farmer',
      apiUrl: '${baseUrl}/farmers/${uuid}/',
      callType: ApiCallType.PUT,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gender''',
      ));
  String? ageGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.age_group''',
      ));
  String? farmerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_type''',
      ));
  String? farmerNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_number''',
      ));
  String? nrc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nrc''',
      ));
  String? village(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.village''',
      ));
  String? farmerGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_group''',
      ));
  int? homeVetCampID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.home_vet_camp''',
      ));
  int? wardID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.ward''',
      ));
  bool? consentComplete(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.consent_complete''',
      ));
  bool? phoneVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.phone_verified''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  int? capturedBy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.captured_by''',
      ));
  int? duplicatesOpen(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.duplicates_open''',
      ));
  List? farms(dynamic response) => getJsonField(
        response,
        r'''$.farms''',
        true,
      ) as List?;
  String? maskedNRC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.identity.nrc''',
      ));
  String? uuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uuid''',
      ));
}

class AddFarmerCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);
    final ffApiRequestBody = '''
{
  "first_name": ${firstName == null ? 'null' : '"${escapeStringForJson(firstName)}"'},
  "middle_name": ${middleName == null ? 'null' : '"${escapeStringForJson(middleName)}"'},
  "surname": ${surname == null ? 'null' : '"${escapeStringForJson(surname)}"'},
  "gender": ${gender == null ? 'null' : '"${escapeStringForJson(gender)}"'},
  "date_of_birth": ${dateOfBirth == null ? 'null' : '"${escapeStringForJson(dateOfBirth)}"'},
  "age_group": ${ageGroup == null ? 'null' : '"${escapeStringForJson(ageGroup)}"'},
  "farmer_type": ${farmerType == null ? 'null' : '"${escapeStringForJson(farmerType)}"'},
  "farmer_number": ${farmerNumber == null ? 'null' : '"${escapeStringForJson(farmerNumber)}"'},
  "nrc": ${nrc == null ? 'null' : '"${escapeStringForJson(nrc)}"'},
  "phone": ${phone == null ? 'null' : '"${escapeStringForJson(phone)}"'},
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "village": ${village == null ? 'null' : '"${escapeStringForJson(village)}"'},
  "household_head_name": ${householdHeadName == null ? 'null' : '"${escapeStringForJson(householdHeadName)}"'},
  "farmer_group": ${farmerGroup == null ? 'null' : '"${escapeStringForJson(farmerGroup)}"'},
  "home_vet_camp": ${homeVetCamp == null ? 'null' : '"${homeVetCamp}"'},
  "ward": ${ward == null ? 'null' : '"${ward}"'},
  "chief": ${chief == null ? 'null' : '"${chief}"'},
  "consent_complete": ${consentComplete == null ? 'null' : '"${consentComplete}"'},
  "phone_verified": ${phoneVerified == null ? 'null' : '"${phoneVerified}"'},
  "return_reason": ${returnReason == null ? 'null' : '"${escapeStringForJson(returnReason)}"'},
  "farms": ${farms}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Add Farmer',
      apiUrl: '${baseUrl}/farmers/',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gender''',
      ));
  String? ageGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.age_group''',
      ));
  String? farmerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_type''',
      ));
  String? farmerNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_number''',
      ));
  String? nrc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nrc''',
      ));
  String? village(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.village''',
      ));
  String? farmerGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_group''',
      ));
  int? homeVetCampID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.home_vet_camp''',
      ));
  int? wardID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.ward''',
      ));
  bool? consentComplete(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.consent_complete''',
      ));
  bool? phoneVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.phone_verified''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  int? capturedBy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.captured_by''',
      ));
  int? duplicatesOpen(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.duplicates_open''',
      ));
  List? farms(dynamic response) => getJsonField(
        response,
        r'''$.farms''',
        true,
      ) as List?;
  String? maskedNRC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.identity.nrc''',
      ));
  String? uuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uuid''',
      ));
}

class AddFarmersBULKCall {
  Future<ApiCallResponse> call({
    String? batchID = '',
    String? deviceID = '',
    dynamic farmersJSONListJson,
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farmersJSONList = _serializeJson(farmersJSONListJson, true);
    final farms = _serializeJson(farmsJson, true);
    final ffApiRequestBody = '''
{
  "batch_id": ${batchID == null ? 'null' : '"${escapeStringForJson(batchID)}"'},
  "device_id": ${deviceID == null ? 'null' : '"${escapeStringForJson(deviceID)}"'},
  "farmers": ${farmersJSONList}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Add Farmers BULK',
      apiUrl: '${baseUrl}/farmers/bulk-upload/',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? batchID(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.batch_id''',
      ));
  int? total(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.total''',
      ));
  int? created(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.created''',
      ));
  int? duplicates(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.duplicates''',
      ));
  int? failed(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.failed''',
      ));
  bool? success(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.success''',
      ));
  List? failedResults(dynamic response) => getJsonField(
        response,
        r'''$.results[:].farmer''',
        true,
      ) as List?;
}

class DeleteFarmerCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);

    return ApiManager.instance.makeApiCall(
      callName: 'Delete Farmer',
      apiUrl: '${baseUrl}/farmers/${uuid}/',
      callType: ApiCallType.DELETE,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gender''',
      ));
  String? ageGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.age_group''',
      ));
  String? farmerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_type''',
      ));
  String? farmerNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_number''',
      ));
  String? nrc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nrc''',
      ));
  String? village(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.village''',
      ));
  String? farmerGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_group''',
      ));
  int? homeVetCampID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.home_vet_camp''',
      ));
  int? wardID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.ward''',
      ));
  bool? consentComplete(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.consent_complete''',
      ));
  bool? phoneVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.phone_verified''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  int? capturedBy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.captured_by''',
      ));
  int? duplicatesOpen(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.duplicates_open''',
      ));
  List? farms(dynamic response) => getJsonField(
        response,
        r'''$.farms''',
        true,
      ) as List?;
  String? maskedNRC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.identity.nrc''',
      ));
  String? uuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uuid''',
      ));
}

class GetFarmerHistoryCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);

    return ApiManager.instance.makeApiCall(
      callName: 'Get Farmer History',
      apiUrl: '${baseUrl}/farmers/${uuid}/history/',
      callType: ApiCallType.GET,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.surname''',
      ));
  String? gender(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.gender''',
      ));
  String? ageGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.age_group''',
      ));
  String? farmerType(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_type''',
      ));
  String? farmerNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_number''',
      ));
  String? nrc(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.nrc''',
      ));
  String? village(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.village''',
      ));
  String? farmerGroup(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.farmer_group''',
      ));
  int? homeVetCampID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.home_vet_camp''',
      ));
  int? wardID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.ward''',
      ));
  bool? consentComplete(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.consent_complete''',
      ));
  bool? phoneVerified(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.phone_verified''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.status''',
      ));
  int? capturedBy(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.captured_by''',
      ));
  int? duplicatesOpen(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.duplicates_open''',
      ));
  List? farms(dynamic response) => getJsonField(
        response,
        r'''$.farms''',
        true,
      ) as List?;
  String? maskedNRC(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.identity.nrc''',
      ));
  String? uuid(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uuid''',
      ));
}

/// End Farmers Group Code

/// Start Authentication Group Code

class AuthenticationGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? csrfToken = '',
  }) =>
      'https://pastime-husband-enduring.ngrok-free.dev/api';
  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Content-Type': 'application/json',
    'X-CSRFToken': '[csrfToken]',
    'Accept': 'application/json',
    'ngrok-skip-browser-warning': 'true',
  };
  static CSRFTokenCall cSRFTokenCall = CSRFTokenCall();
  static LoginCall loginCall = LoginCall();
  static GetTokenCall getTokenCall = GetTokenCall();
  static AuthCsrfRetrieveCall authCsrfRetrieveCall = AuthCsrfRetrieveCall();
  static AuthDeviceSignInCreateCall authDeviceSignInCreateCall =
      AuthDeviceSignInCreateCall();
  static AuthLoginCreateCall authLoginCreateCall = AuthLoginCreateCall();
  static AuthTokenCreateCall authTokenCreateCall = AuthTokenCreateCall();
  static AuthTokenRefreshCreateCall authTokenRefreshCreateCall =
      AuthTokenRefreshCreateCall();
  static VerifyOTPCall verifyOTPCall = VerifyOTPCall();
  static ResendOTPCall resendOTPCall = ResendOTPCall();
  static RefreshJWTCall refreshJWTCall = RefreshJWTCall();
}

class CSRFTokenCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'CSRF Token',
      apiUrl: '${baseUrl}/auth/csrf/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  String? cSRFToken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.csrfToken''',
      ));
}

class LoginCall {
  Future<ApiCallResponse> call({
    String? username = '',
    String? password = '',
    String? csrfToken = '',
    String? firstName = '',
    String? middleName = '',
    String? surname = '',
    String? gender = '',
    String? dateOfBirth = '',
    String? ageGroup = '',
    String? farmerType = '',
    String? farmerNumber = '',
    String? nrc = '',
    String? phone = '',
    String? email = '',
    String? village = '',
    String? householdHeadName = '',
    String? farmerGroup = '',
    int? homeVetCamp,
    int? ward,
    int? chief,
    bool? consentComplete,
    bool? phoneVerified,
    String? returnReason = '',
    dynamic farmsJson,
    String? jwt = '',
  }) async {
    final baseUrl = FarmersGroup.getBaseUrl(
      csrfToken: csrfToken,
      firstName: firstName,
      middleName: middleName,
      surname: surname,
      gender: gender,
      dateOfBirth: dateOfBirth,
      ageGroup: ageGroup,
      farmerType: farmerType,
      farmerNumber: farmerNumber,
      nrc: nrc,
      phone: phone,
      email: email,
      village: village,
      householdHeadName: householdHeadName,
      farmerGroup: farmerGroup,
      homeVetCamp: homeVetCamp,
      ward: ward,
      chief: chief,
      consentComplete: consentComplete,
      phoneVerified: phoneVerified,
      returnReason: returnReason,
      farmsJson: farmsJson,
      jwt: jwt,
    );

    final farms = _serializeJson(farmsJson, true);
    final ffApiRequestBody = '''
{
  "username": ${username == null ? 'null' : '"${escapeStringForJson(username)}"'},
  "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Login',
      apiUrl: '${baseUrl}/auth/login/',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwt}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  bool? authenticatedBool(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.authenticated''',
      ));
  dynamic userData(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  int? userID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.id''',
      ));
  String? username(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.username''',
      ));
}

class GetTokenCall {
  Future<ApiCallResponse> call({
    String? username = '',
    String? password = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "username": ${username == null ? 'null' : '"${escapeStringForJson(username)}"'},
  "password": ${password == null ? 'null' : '"${escapeStringForJson(password)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Get Token',
      apiUrl: '${baseUrl}/auth/token/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  bool? otpRequired(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.otp_required''',
      ));
  bool? authenticated(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.authenticated''',
      ));
  int? challengeID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.challenge_id''',
      ));
  String? destination(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.destination''',
      ));
  int? expiresIn(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.expires_in''',
      ));
  int? resendAfter(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.resend_after''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.message''',
      ));
  String? errorMessage(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.error.message''',
      ));
}

class AuthCsrfRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'auth_csrf_retrieve',
      apiUrl: '${baseUrl}/api/auth/csrf/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class AuthDeviceSignInCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'auth_device_sign_in_create',
      apiUrl: '${baseUrl}/api/auth/device/sign-in/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class AuthLoginCreateCall {
  Future<ApiCallResponse> call({
    LoginRequestRequestStruct? loginRequestRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final loginRequestRequest = loginRequestRequestStruct == null
        ? 'null'
        : _serializeJson(loginRequestRequestStruct.toMap());
    final ffApiRequestBody = '''
${loginRequestRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'auth_login_create',
      apiUrl: '${baseUrl}/api/auth/login/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class AuthTokenCreateCall {
  Future<ApiCallResponse> call({
    CustomTokenObtainPairRequestStruct? customTokenObtainPairRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final customTokenObtainPairRequest =
        customTokenObtainPairRequestStruct == null
            ? 'null'
            : _serializeJson(customTokenObtainPairRequestStruct.toMap());
    final ffApiRequestBody = '''
${customTokenObtainPairRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'auth_token_create',
      apiUrl: '${baseUrl}/api/auth/token/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class AuthTokenRefreshCreateCall {
  Future<ApiCallResponse> call({
    TokenRefreshRequestStruct? tokenRefreshRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final tokenRefreshRequest = tokenRefreshRequestStruct == null
        ? 'null'
        : _serializeJson(tokenRefreshRequestStruct.toMap());
    final ffApiRequestBody = '''
${tokenRefreshRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'auth_token_refresh_create',
      apiUrl: '${baseUrl}/api/auth/token/refresh/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class VerifyOTPCall {
  Future<ApiCallResponse> call({
    String? challengeID = '',
    String? code = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "challenge_id": ${challengeID == null ? 'null' : '"${escapeStringForJson(challengeID)}"'},
  "code": ${code == null ? 'null' : '"${escapeStringForJson(code)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Verify OTP',
      apiUrl: '${baseUrl}/auth/otp/verify/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  bool? authenticated(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.authenticated''',
      ));
  String? access(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.access''',
      ));
  String? refresh(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.refresh''',
      ));
  dynamic userData(dynamic response) => getJsonField(
        response,
        r'''$.user''',
      );
  int? userID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user.id''',
      ));
  String? username(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.username''',
      ));
  String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.email''',
      ));
  String? firstName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.first_name''',
      ));
  String? lastName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.last_name''',
      ));
  String? fullName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.user.full_name''',
      ));
  bool? isStaff(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.is_staff''',
      ));
  bool? isSuperUser(dynamic response) => castToType<bool>(getJsonField(
        response,
        r'''$.user.is_superuser''',
      ));
}

class ResendOTPCall {
  Future<ApiCallResponse> call({
    String? challengeID = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "challenge_id": ${challengeID == null ? 'null' : '"${escapeStringForJson(challengeID)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'Resend OTP',
      apiUrl: '${baseUrl}/auth/otp/resend/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class RefreshJWTCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = AuthenticationGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Refresh JWT',
      apiUrl: '${baseUrl}/auth/token/refresh/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      bodyType: BodyType.NONE,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

/// End Authentication Group Code

/// Start Farmer Registry API Group Code

class FarmerRegistryAPIGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? csrfToken = '',
  }) =>
      'https://pastime-husband-enduring.ngrok-free.dev/api';
  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'Content-Type': 'application/json',
    'X-CSRFToken': '[csrfToken]',
    'Accept': 'application/json',
    'ngrok-skip-browser-warning': 'true',
  };
  static DuplicatesRetrieveCall duplicatesRetrieveCall =
      DuplicatesRetrieveCall();
  static DuplicatesCreateCall duplicatesCreateCall = DuplicatesCreateCall();
  static DuplicatesResolveRetrieveCall duplicatesResolveRetrieveCall =
      DuplicatesResolveRetrieveCall();
  static DuplicatesResolveCreateCall duplicatesResolveCreateCall =
      DuplicatesResolveCreateCall();
  static FarmersListCall farmersListCall = FarmersListCall();
  static FarmersCreateCall farmersCreateCall = FarmersCreateCall();
  static FarmersRetrieveCall farmersRetrieveCall = FarmersRetrieveCall();
  static FarmersUpdateCall farmersUpdateCall = FarmersUpdateCall();
  static FarmersPartialUpdateCall farmersPartialUpdateCall =
      FarmersPartialUpdateCall();
  static FarmersDestroyCall farmersDestroyCall = FarmersDestroyCall();
  static FarmersChangesRetrieveCall farmersChangesRetrieveCall =
      FarmersChangesRetrieveCall();
  static FarmersHistoryRetrieveCall farmersHistoryRetrieveCall =
      FarmersHistoryRetrieveCall();
  static FarmersSubmitCreateCall farmersSubmitCreateCall =
      FarmersSubmitCreateCall();
  static GeoBasemapCreateCall geoBasemapCreateCall = GeoBasemapCreateCall();
  static GeoBasemapPartialUpdateCall geoBasemapPartialUpdateCall =
      GeoBasemapPartialUpdateCall();
  static GeoLocateRetrieveCall geoLocateRetrieveCall = GeoLocateRetrieveCall();
  static GeoLocateCreateCall geoLocateCreateCall = GeoLocateCreateCall();
  static GeoLocatePartialUpdateCall geoLocatePartialUpdateCall =
      GeoLocatePartialUpdateCall();
  static GeoMyAreaRetrieveCall geoMyAreaRetrieveCall = GeoMyAreaRetrieveCall();
  static GeoPinsRetrieveCall geoPinsRetrieveCall = GeoPinsRetrieveCall();
  static GeoPinsCreateCall geoPinsCreateCall = GeoPinsCreateCall();
  static GeoPinsPartialUpdateCall geoPinsPartialUpdateCall =
      GeoPinsPartialUpdateCall();
  static GeoSetupRetrieveCall geoSetupRetrieveCall = GeoSetupRetrieveCall();
  static GeoSetupCreateCall geoSetupCreateCall = GeoSetupCreateCall();
  static GeoSetupPartialUpdateCall geoSetupPartialUpdateCall =
      GeoSetupPartialUpdateCall();
  static GeoTerrainRetrieveCall geoTerrainRetrieveCall =
      GeoTerrainRetrieveCall();
  static GeoTerrainCreateCall geoTerrainCreateCall = GeoTerrainCreateCall();
  static GeoTerrainPartialUpdateCall geoTerrainPartialUpdateCall =
      GeoTerrainPartialUpdateCall();
  static GeoUpdatesRetrieveCall geoUpdatesRetrieveCall =
      GeoUpdatesRetrieveCall();
  static GeoUpdatesCreateCall geoUpdatesCreateCall = GeoUpdatesCreateCall();
  static GeoUpdatesPartialUpdateCall geoUpdatesPartialUpdateCall =
      GeoUpdatesPartialUpdateCall();
  static GeoUpdatesRetrieve2Call geoUpdatesRetrieve2Call =
      GeoUpdatesRetrieve2Call();
  static GeoUpdatesCreate2Call geoUpdatesCreate2Call = GeoUpdatesCreate2Call();
  static GeoUpdatesPartialUpdate2Call geoUpdatesPartialUpdate2Call =
      GeoUpdatesPartialUpdate2Call();
  static GeoUpdatesPullRetrieveCall geoUpdatesPullRetrieveCall =
      GeoUpdatesPullRetrieveCall();
  static GeoUpdatesPullCreateCall geoUpdatesPullCreateCall =
      GeoUpdatesPullCreateCall();
  static GeoUpdatesPullPartialUpdateCall geoUpdatesPullPartialUpdateCall =
      GeoUpdatesPullPartialUpdateCall();
  static LookupRetrieveCall lookupRetrieveCall = LookupRetrieveCall();
  static OfficersAssignmentsRetrieveCall officersAssignmentsRetrieveCall =
      OfficersAssignmentsRetrieveCall();
  static OfficersAssignmentsCreateCall officersAssignmentsCreateCall =
      OfficersAssignmentsCreateCall();
  static OfficersAssignmentsPartialUpdateCall
      officersAssignmentsPartialUpdateCall =
      OfficersAssignmentsPartialUpdateCall();
  static OfficersAssignmentsRetrieve2Call officersAssignmentsRetrieve2Call =
      OfficersAssignmentsRetrieve2Call();
  static OfficersAssignmentsCreate2Call officersAssignmentsCreate2Call =
      OfficersAssignmentsCreate2Call();
  static OfficersAssignmentsPartialUpdate2Call
      officersAssignmentsPartialUpdate2Call =
      OfficersAssignmentsPartialUpdate2Call();
  static OfficersAssignmentsEndRetrieveCall officersAssignmentsEndRetrieveCall =
      OfficersAssignmentsEndRetrieveCall();
  static OfficersAssignmentsEndCreateCall officersAssignmentsEndCreateCall =
      OfficersAssignmentsEndCreateCall();
  static OfficersAssignmentsEndPartialUpdateCall
      officersAssignmentsEndPartialUpdateCall =
      OfficersAssignmentsEndPartialUpdateCall();
  static OfficersAssignmentsMeRetrieveCall officersAssignmentsMeRetrieveCall =
      OfficersAssignmentsMeRetrieveCall();
  static OfficersPeopleRetrieveCall officersPeopleRetrieveCall =
      OfficersPeopleRetrieveCall();
  static OfficersPeopleCreateCall officersPeopleCreateCall =
      OfficersPeopleCreateCall();
  static OfficersPeoplePartialUpdateCall officersPeoplePartialUpdateCall =
      OfficersPeoplePartialUpdateCall();
  static OfficersPeopleMoveRetrieveCall officersPeopleMoveRetrieveCall =
      OfficersPeopleMoveRetrieveCall();
  static OfficersPeopleMoveCreateCall officersPeopleMoveCreateCall =
      OfficersPeopleMoveCreateCall();
  static OfficersPeopleMovePartialUpdateCall
      officersPeopleMovePartialUpdateCall =
      OfficersPeopleMovePartialUpdateCall();
  static OfficersRoleRequestsRetrieveCall officersRoleRequestsRetrieveCall =
      OfficersRoleRequestsRetrieveCall();
  static OfficersRoleRequestsCreateCall officersRoleRequestsCreateCall =
      OfficersRoleRequestsCreateCall();
  static OfficersRoleRequestsPartialUpdateCall
      officersRoleRequestsPartialUpdateCall =
      OfficersRoleRequestsPartialUpdateCall();
  static OfficersRoleRequestsApproveRetrieveCall
      officersRoleRequestsApproveRetrieveCall =
      OfficersRoleRequestsApproveRetrieveCall();
  static OfficersRoleRequestsApproveCreateCall
      officersRoleRequestsApproveCreateCall =
      OfficersRoleRequestsApproveCreateCall();
  static OfficersRoleRequestsApprovePartialUpdateCall
      officersRoleRequestsApprovePartialUpdateCall =
      OfficersRoleRequestsApprovePartialUpdateCall();
  static OfficersRoleRequestsRejectRetrieveCall
      officersRoleRequestsRejectRetrieveCall =
      OfficersRoleRequestsRejectRetrieveCall();
  static OfficersRoleRequestsRejectCreateCall
      officersRoleRequestsRejectCreateCall =
      OfficersRoleRequestsRejectCreateCall();
  static OfficersRoleRequestsRejectPartialUpdateCall
      officersRoleRequestsRejectPartialUpdateCall =
      OfficersRoleRequestsRejectPartialUpdateCall();
  static OfficersRoleRequestsWithdrawRetrieveCall
      officersRoleRequestsWithdrawRetrieveCall =
      OfficersRoleRequestsWithdrawRetrieveCall();
  static OfficersRoleRequestsWithdrawCreateCall
      officersRoleRequestsWithdrawCreateCall =
      OfficersRoleRequestsWithdrawCreateCall();
  static OfficersRoleRequestsWithdrawPartialUpdateCall
      officersRoleRequestsWithdrawPartialUpdateCall =
      OfficersRoleRequestsWithdrawPartialUpdateCall();
  static OfficersRolesRetrieveCall officersRolesRetrieveCall =
      OfficersRolesRetrieveCall();
  static OfficersRolesCreateCall officersRolesCreateCall =
      OfficersRolesCreateCall();
  static OfficersRolesPartialUpdateCall officersRolesPartialUpdateCall =
      OfficersRolesPartialUpdateCall();
  static OfficersRolesRetrieve2Call officersRolesRetrieve2Call =
      OfficersRolesRetrieve2Call();
  static OfficersRolesCreate2Call officersRolesCreate2Call =
      OfficersRolesCreate2Call();
  static OfficersRolesPartialUpdate2Call officersRolesPartialUpdate2Call =
      OfficersRolesPartialUpdate2Call();
  static OfficersRolesArchiveRetrieveCall officersRolesArchiveRetrieveCall =
      OfficersRolesArchiveRetrieveCall();
  static OfficersRolesArchiveCreateCall officersRolesArchiveCreateCall =
      OfficersRolesArchiveCreateCall();
  static OfficersRolesArchivePartialUpdateCall
      officersRolesArchivePartialUpdateCall =
      OfficersRolesArchivePartialUpdateCall();
  static OfficersRolesPermissionsRetrieveCall
      officersRolesPermissionsRetrieveCall =
      OfficersRolesPermissionsRetrieveCall();
  static OfficersRolesPermissionsCreateCall officersRolesPermissionsCreateCall =
      OfficersRolesPermissionsCreateCall();
  static OfficersRolesPermissionsPartialUpdateCall
      officersRolesPermissionsPartialUpdateCall =
      OfficersRolesPermissionsPartialUpdateCall();
  static OtpCreateCall otpCreateCall = OtpCreateCall();
  static OtpVerifyCreateCall otpVerifyCreateCall = OtpVerifyCreateCall();
  static ReferenceRetrieveCall referenceRetrieveCall = ReferenceRetrieveCall();
  static SyncAreaIndexRetrieveCall syncAreaIndexRetrieveCall =
      SyncAreaIndexRetrieveCall();
  static SyncAreaIndexCreateCall syncAreaIndexCreateCall =
      SyncAreaIndexCreateCall();
  static SyncAreaIndexPartialUpdateCall syncAreaIndexPartialUpdateCall =
      SyncAreaIndexPartialUpdateCall();
  static SyncChangesRetrieveCall syncChangesRetrieveCall =
      SyncChangesRetrieveCall();
  static SyncChangesCreateCall syncChangesCreateCall = SyncChangesCreateCall();
  static SyncChangesPartialUpdateCall syncChangesPartialUpdateCall =
      SyncChangesPartialUpdateCall();
  static SyncUploadRetrieveCall syncUploadRetrieveCall =
      SyncUploadRetrieveCall();
  static SyncUploadCreateCall syncUploadCreateCall = SyncUploadCreateCall();
  static SyncUploadPartialUpdateCall syncUploadPartialUpdateCall =
      SyncUploadPartialUpdateCall();
}

class DuplicatesRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'duplicates_retrieve',
      apiUrl: '${baseUrl}/api/duplicates/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class DuplicatesCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    DuplicateResolutionSchemaRequestStruct?
        duplicateResolutionSchemaRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final duplicateResolutionSchemaRequest =
        duplicateResolutionSchemaRequestStruct == null
            ? 'null'
            : _serializeJson(duplicateResolutionSchemaRequestStruct.toMap());
    final ffApiRequestBody = '''
${duplicateResolutionSchemaRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'duplicates_create',
      apiUrl: '${baseUrl}/api/duplicates/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class DuplicatesResolveRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'duplicates_resolve_retrieve',
      apiUrl: '${baseUrl}/api/duplicates/${id}/resolve/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class DuplicatesResolveCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    DuplicateResolutionSchemaRequestStruct?
        duplicateResolutionSchemaRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final duplicateResolutionSchemaRequest =
        duplicateResolutionSchemaRequestStruct == null
            ? 'null'
            : _serializeJson(duplicateResolutionSchemaRequestStruct.toMap());
    final ffApiRequestBody = '''
${duplicateResolutionSchemaRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'duplicates_resolve_create',
      apiUrl: '${baseUrl}/api/duplicates/${id}/resolve/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersListCall {
  Future<ApiCallResponse> call({
    int? homeVetCamp,
    String? ordering = '',
    int? page,
    int? pageSize,
    String? search = '',
    String? status = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'farmers_list',
      apiUrl: '${baseUrl}/api/farmers/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {
        'home_vet_camp': homeVetCamp,
        'ordering': ordering,
        'page': page,
        'page_size': pageSize,
        'search': search,
        'status': status,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "first_name": "",
  "middle_name": "",
  "surname": "",
  "gender": "",
  "date_of_birth": "",
  "age_group": "",
  "farmer_type": "",
  "farmer_number": "",
  "nrc": "",
  "phone": "",
  "email": "",
  "village": "",
  "household_head_name": "",
  "farmer_group": "",
  "home_vet_camp": 0,
  "ward": 0,
  "chief": 0,
  "consent_complete": false,
  "phone_verified": false,
  "return_reason": "",
  "duplicates_open": 0,
  "farms": [
    {
      "name": "",
      "village": "",
      "latitude": "",
      "longitude": "",
      "location_description": "",
      "vet_camp": 0,
      "livestock": [
        {
          "species": "",
          "count": 0,
          "production_type": ""
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'farmers_create',
      apiUrl: '${baseUrl}/api/farmers/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersRetrieveCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'farmers_retrieve',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersUpdateCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "first_name": "",
  "middle_name": "",
  "surname": "",
  "gender": "",
  "date_of_birth": "",
  "age_group": "",
  "farmer_type": "",
  "farmer_number": "",
  "nrc": "",
  "phone": "",
  "email": "",
  "village": "",
  "household_head_name": "",
  "farmer_group": "",
  "home_vet_camp": 0,
  "ward": 0,
  "chief": 0,
  "consent_complete": false,
  "phone_verified": false,
  "return_reason": "",
  "duplicates_open": 0,
  "farms": [
    {
      "name": "",
      "village": "",
      "latitude": "",
      "longitude": "",
      "location_description": "",
      "vet_camp": 0,
      "livestock": [
        {
          "species": "",
          "count": 0,
          "production_type": ""
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'farmers_update',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/',
      callType: ApiCallType.PUT,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "first_name": "",
  "middle_name": "",
  "surname": "",
  "gender": "",
  "date_of_birth": "",
  "age_group": "",
  "farmer_type": "",
  "farmer_number": "",
  "nrc": "",
  "phone": "",
  "email": "",
  "village": "",
  "household_head_name": "",
  "farmer_group": "",
  "home_vet_camp": 0,
  "ward": 0,
  "chief": 0,
  "consent_complete": false,
  "phone_verified": false,
  "return_reason": "",
  "duplicates_open": 0,
  "farms": [
    {
      "name": "",
      "village": "",
      "latitude": "",
      "longitude": "",
      "location_description": "",
      "vet_camp": 0,
      "livestock": [
        {
          "species": "",
          "count": 0,
          "production_type": ""
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'farmers_partial_update',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersDestroyCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'farmers_destroy',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/',
      callType: ApiCallType.DELETE,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersChangesRetrieveCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'farmers_changes_retrieve',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/changes/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersHistoryRetrieveCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'farmers_history_retrieve',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/history/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class FarmersSubmitCreateCall {
  Future<ApiCallResponse> call({
    String? uuid = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{
  "first_name": "",
  "middle_name": "",
  "surname": "",
  "gender": "",
  "date_of_birth": "",
  "age_group": "",
  "farmer_type": "",
  "farmer_number": "",
  "nrc": "",
  "phone": "",
  "email": "",
  "village": "",
  "household_head_name": "",
  "farmer_group": "",
  "home_vet_camp": 0,
  "ward": 0,
  "chief": 0,
  "consent_complete": false,
  "phone_verified": false,
  "return_reason": "",
  "duplicates_open": 0,
  "farms": [
    {
      "name": "",
      "village": "",
      "latitude": "",
      "longitude": "",
      "location_description": "",
      "vet_camp": 0,
      "livestock": [
        {
          "species": "",
          "count": 0,
          "production_type": ""
        }
      ]
    }
  ]
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'farmers_submit_create',
      apiUrl: '${baseUrl}/api/farmers/${uuid}/submit/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoBasemapCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_basemap_create',
      apiUrl: '${baseUrl}/api/geo/basemap/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoBasemapPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_basemap_partial_update',
      apiUrl: '${baseUrl}/api/geo/basemap/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoLocateRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_locate_retrieve',
      apiUrl: '${baseUrl}/api/geo/locate/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoLocateCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_locate_create',
      apiUrl: '${baseUrl}/api/geo/locate/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoLocatePartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_locate_partial_update',
      apiUrl: '${baseUrl}/api/geo/locate/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoMyAreaRetrieveCall {
  Future<ApiCallResponse> call({
    String? level = '',
    String? parent = '',
    String? pk = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_my_area_retrieve',
      apiUrl: '${baseUrl}/api/geo/my-area/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {
        'parent': parent,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoPinsRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_pins_retrieve',
      apiUrl: '${baseUrl}/api/geo/pins/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoPinsCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_pins_create',
      apiUrl: '${baseUrl}/api/geo/pins/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoPinsPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_pins_partial_update',
      apiUrl: '${baseUrl}/api/geo/pins/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoSetupRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_setup_retrieve',
      apiUrl: '${baseUrl}/api/geo/setup/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoSetupCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_setup_create',
      apiUrl: '${baseUrl}/api/geo/setup/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoSetupPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_setup_partial_update',
      apiUrl: '${baseUrl}/api/geo/setup/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoTerrainRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_terrain_retrieve',
      apiUrl: '${baseUrl}/api/geo/terrain/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoTerrainCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_terrain_create',
      apiUrl: '${baseUrl}/api/geo/terrain/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoTerrainPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_terrain_partial_update',
      apiUrl: '${baseUrl}/api/geo/terrain/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_retrieve',
      apiUrl: '${baseUrl}/api/geo/updates/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  List? updatesData(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
        true,
      ) as List?;
}

class GeoUpdatesCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_create',
      apiUrl: '${baseUrl}/api/geo/updates/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_partial_update',
      apiUrl: '${baseUrl}/api/geo/updates/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesRetrieve2Call {
  Future<ApiCallResponse> call({
    String? id = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_retrieve_2',
      apiUrl: '${baseUrl}/api/geo/updates/${id}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesCreate2Call {
  Future<ApiCallResponse> call({
    String? id = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_create_2',
      apiUrl: '${baseUrl}/api/geo/updates/${id}/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesPartialUpdate2Call {
  Future<ApiCallResponse> call({
    String? id = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_partial_update_2',
      apiUrl: '${baseUrl}/api/geo/updates/${id}/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesPullRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_pull_retrieve',
      apiUrl: '${baseUrl}/api/geo/updates/pull/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesPullCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_pull_create',
      apiUrl: '${baseUrl}/api/geo/updates/pull/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoUpdatesPullPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'geo_updates_pull_partial_update',
      apiUrl: '${baseUrl}/api/geo/updates/pull/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class LookupRetrieveCall {
  Future<ApiCallResponse> call({
    String? nrc = '',
    String? phone = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'lookup_retrieve',
      apiUrl: '${baseUrl}/api/lookup/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {
        'nrc': nrc,
        'phone': phone,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  dynamic result(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class OfficersAssignmentsRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_retrieve',
      apiUrl: '${baseUrl}/api/officers/assignments/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_create',
      apiUrl: '${baseUrl}/api/officers/assignments/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_partial_update',
      apiUrl: '${baseUrl}/api/officers/assignments/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsRetrieve2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_retrieve_2',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsCreate2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_create_2',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsPartialUpdate2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_partial_update_2',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsEndRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_end_retrieve',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/end/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsEndCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_end_create',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/end/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsEndPartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_end_partial_update',
      apiUrl: '${baseUrl}/api/officers/assignments/${id}/end/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersAssignmentsMeRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_assignments_me_retrieve',
      apiUrl: '${baseUrl}/api/officers/assignments/me/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeopleRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_retrieve',
      apiUrl: '${baseUrl}/api/officers/people/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeopleCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_create',
      apiUrl: '${baseUrl}/api/officers/people/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeoplePartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_partial_update',
      apiUrl: '${baseUrl}/api/officers/people/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeopleMoveRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_move_retrieve',
      apiUrl: '${baseUrl}/api/officers/people/${id}/move/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeopleMoveCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_move_create',
      apiUrl: '${baseUrl}/api/officers/people/${id}/move/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersPeopleMovePartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_people_move_partial_update',
      apiUrl: '${baseUrl}/api/officers/people/${id}/move/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_retrieve',
      apiUrl: '${baseUrl}/api/officers/role-requests/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_create',
      apiUrl: '${baseUrl}/api/officers/role-requests/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_partial_update',
      apiUrl: '${baseUrl}/api/officers/role-requests/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsApproveRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_approve_retrieve',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/approve/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsApproveCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_approve_create',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/approve/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsApprovePartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_approve_partial_update',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/approve/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsRejectRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_reject_retrieve',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/reject/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsRejectCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_reject_create',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/reject/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsRejectPartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_reject_partial_update',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/reject/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsWithdrawRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_withdraw_retrieve',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/withdraw/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsWithdrawCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_withdraw_create',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/withdraw/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRoleRequestsWithdrawPartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_role_requests_withdraw_partial_update',
      apiUrl: '${baseUrl}/api/officers/role-requests/${id}/withdraw/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_retrieve',
      apiUrl: '${baseUrl}/api/officers/roles/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_create',
      apiUrl: '${baseUrl}/api/officers/roles/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_partial_update',
      apiUrl: '${baseUrl}/api/officers/roles/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesRetrieve2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_retrieve_2',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesCreate2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_create_2',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesPartialUpdate2Call {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_partial_update_2',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesArchiveRetrieveCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_archive_retrieve',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/archive/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesArchiveCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_archive_create',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/archive/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesArchivePartialUpdateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_archive_partial_update',
      apiUrl: '${baseUrl}/api/officers/roles/${id}/archive/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesPermissionsRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_permissions_retrieve',
      apiUrl: '${baseUrl}/api/officers/roles/permissions/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesPermissionsCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_permissions_create',
      apiUrl: '${baseUrl}/api/officers/roles/permissions/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OfficersRolesPermissionsPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'officers_roles_permissions_partial_update',
      apiUrl: '${baseUrl}/api/officers/roles/permissions/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OtpCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    OtpRequestSchemaRequestStruct? otpRequestSchemaRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final otpRequestSchemaRequest = otpRequestSchemaRequestStruct == null
        ? 'null'
        : _serializeJson(otpRequestSchemaRequestStruct.toMap());
    final ffApiRequestBody = '''
${otpRequestSchemaRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'otp_create',
      apiUrl: '${baseUrl}/api/otp/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class OtpVerifyCreateCall {
  Future<ApiCallResponse> call({
    int? id,
    String? jwtAuth = '',
    OtpRequestSchemaRequestStruct? otpRequestSchemaRequestStruct,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final otpRequestSchemaRequest = otpRequestSchemaRequestStruct == null
        ? 'null'
        : _serializeJson(otpRequestSchemaRequestStruct.toMap());
    final ffApiRequestBody = '''
${otpRequestSchemaRequest}''';
    return ApiManager.instance.makeApiCall(
      callName: 'otp_verify_create',
      apiUrl: '${baseUrl}/api/otp/${id}/verify/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class ReferenceRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'reference_retrieve',
      apiUrl: '${baseUrl}/api/reference/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncAreaIndexRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'sync_area_index_retrieve',
      apiUrl: '${baseUrl}/api/sync/area-index/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncAreaIndexCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_area_index_create',
      apiUrl: '${baseUrl}/api/sync/area-index/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncAreaIndexPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_area_index_partial_update',
      apiUrl: '${baseUrl}/api/sync/area-index/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncChangesRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'sync_changes_retrieve',
      apiUrl: '${baseUrl}/api/sync/changes/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncChangesCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_changes_create',
      apiUrl: '${baseUrl}/api/sync/changes/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncChangesPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_changes_partial_update',
      apiUrl: '${baseUrl}/api/sync/changes/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncUploadRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'sync_upload_retrieve',
      apiUrl: '${baseUrl}/api/sync/upload/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncUploadCreateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_upload_create',
      apiUrl: '${baseUrl}/api/sync/upload/',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class SyncUploadPartialUpdateCall {
  Future<ApiCallResponse> call({
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = FarmerRegistryAPIGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    final ffApiRequestBody = '''
{}''';
    return ApiManager.instance.makeApiCall(
      callName: 'sync_upload_partial_update',
      apiUrl: '${baseUrl}/api/sync/upload/',
      callType: ApiCallType.PATCH,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'Content-Type': 'application/json',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

/// End Farmer Registry API Group Code

/// Start Geo Data Group Code

class GeoDataGroup {
  static String getBaseUrl({
    String? jwt = '',
    String? csrfToken = '',
  }) =>
      'https://pastime-husband-enduring.ngrok-free.dev/api';
  static Map<String, String> headers = {
    'Authorization': 'Bearer [jwt]',
    'X-CSRFToken': '[csrfToken]',
    'Accept': 'application/json',
    'ngrok-skip-browser-warning': 'true',
  };
  static GeoRetrieveCall geoRetrieveCall = GeoRetrieveCall();
  static GeoBasemapRetrieveCall geoBasemapRetrieveCall =
      GeoBasemapRetrieveCall();
  static GeoRetrieve2Call geoRetrieve2Call = GeoRetrieve2Call();
  static GetProvincesCall getProvincesCall = GetProvincesCall();
  static GetDistrictsWithinAProvinceCall getDistrictsWithinAProvinceCall =
      GetDistrictsWithinAProvinceCall();
  static GetAgriculturalBlocksWithinADistrictCall
      getAgriculturalBlocksWithinADistrictCall =
      GetAgriculturalBlocksWithinADistrictCall();
  static GetAgriculturalCampsWithinABlockCall
      getAgriculturalCampsWithinABlockCall =
      GetAgriculturalCampsWithinABlockCall();
  static GetConstituenciesWithinADistrictCall
      getConstituenciesWithinADistrictCall =
      GetConstituenciesWithinADistrictCall();
  static GetWardsWithinAConstituencyCall getWardsWithinAConstituencyCall =
      GetWardsWithinAConstituencyCall();
  static GetVeterinaryCampsWithinADistrictCall
      getVeterinaryCampsWithinADistrictCall =
      GetVeterinaryCampsWithinADistrictCall();
  static GetChiefsWithinAProvinceCall getChiefsWithinAProvinceCall =
      GetChiefsWithinAProvinceCall();
  static GetFieldAttributesCall getFieldAttributesCall =
      GetFieldAttributesCall();
}

class GeoRetrieveCall {
  Future<ApiCallResponse> call({
    String? level = '',
    String? parent = '',
    String? pk = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_retrieve',
      apiUrl: '${baseUrl}/api/geo/${level}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {
        'parent': parent,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoBasemapRetrieveCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_basemap_retrieve',
      apiUrl: '${baseUrl}/geo/basemap/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GeoRetrieve2Call {
  Future<ApiCallResponse> call({
    String? id = '',
    String? level = '',
    String? parent = '',
    String? pk = '',
    String? jwtAuth = '',
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'geo_retrieve_2',
      apiUrl: '${baseUrl}/api/geo/${level}/${id}/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
        'Authorization': 'Bearer ${jwtAuth}',
      },
      params: {
        'parent': parent,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }
}

class GetProvincesCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Provinces',
      apiUrl: '${baseUrl}/geo/province/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetDistrictsWithinAProvinceCall {
  Future<ApiCallResponse> call({
    int? provinceID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Districts within a province',
      apiUrl: '${baseUrl}/geo/district/?parent=${provinceID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetAgriculturalBlocksWithinADistrictCall {
  Future<ApiCallResponse> call({
    int? distictID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Agricultural blocks within a district',
      apiUrl: '${baseUrl}/geo/block/?parent=${distictID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetAgriculturalCampsWithinABlockCall {
  Future<ApiCallResponse> call({
    int? blockID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Agricultural camps within a block',
      apiUrl: '${baseUrl}/geo/agricultural_camp/?parent=${blockID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetConstituenciesWithinADistrictCall {
  Future<ApiCallResponse> call({
    int? districtID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Constituencies within a district',
      apiUrl: '${baseUrl}/geo/constituency/?parent=${districtID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetWardsWithinAConstituencyCall {
  Future<ApiCallResponse> call({
    int? constituencyID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Wards within a constituency',
      apiUrl: '${baseUrl}/geo/ward/?parent=${constituencyID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetVeterinaryCampsWithinADistrictCall {
  Future<ApiCallResponse> call({
    int? districtID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Veterinary camps within a district',
      apiUrl: '${baseUrl}/geo/vet_camp/?parent=${districtID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetChiefsWithinAProvinceCall {
  Future<ApiCallResponse> call({
    int? provinceID,
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Chiefs within a province',
      apiUrl: '${baseUrl}/geo/chief/?parent=${provinceID}',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
  List<String>? id(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].id''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
  List<String>? name(dynamic response) => (getJsonField(
        response,
        r'''$.results[:].name''',
        true,
      ) as List?)
          ?.withoutNulls
          .map((x) => castToType<String>(x))
          .withoutNulls
          .toList();
}

class GetFieldAttributesCall {
  Future<ApiCallResponse> call({
    String? jwt = '',
    String? csrfToken = '',
  }) async {
    final baseUrl = GeoDataGroup.getBaseUrl(
      jwt: jwt,
      csrfToken: csrfToken,
    );

    return ApiManager.instance.makeApiCall(
      callName: 'Get Field attributes',
      apiUrl: '${baseUrl}/reference/field-attributes/',
      callType: ApiCallType.GET,
      headers: {
        'Authorization': 'Bearer ${jwt}',
        'X-CSRFToken': '${csrfToken}',
        'Accept': 'application/json',
        'ngrok-skip-browser-warning': 'true',
      },
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      client: ApiManager.getClient(withCredentials: true),
    );
  }

  int? count(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.count''',
      ));
}

/// End Geo Data Group Code

class ForecastCall {
  static Future<ApiCallResponse> call({
    String? query = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Forecast',
      apiUrl: 'http://api.weatherapi.com/v1/current.json',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'key': "3830277210b9422fad0221144262011",
        'q': query,
        'aqi': "no",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? location(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.location.name''',
      ));
  static double? latitude(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.location.lat''',
      ));
  static double? longitude(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.location.lon''',
      ));
  static String? condition(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.current.condition.text''',
      ));
  static double? wind(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$.current.wind_mph''',
      ));
  static double? precipitation(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.current.precip_mm''',
      ));
  static int? humidity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.current.humidity''',
      ));
  static double? temperature(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.current.temp_c''',
      ));
}

class GetCoordinatesReverseCall {
  static Future<ApiCallResponse> call({
    String? q = '',
    String? latitude = '',
    String? longitude = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get Coordinates Reverse',
      apiUrl:
          'https://geocode.maps.co/reverse?lat=${latitude}&lon=${longitude}&api_key=6b0c4d1778c92906783818dby36d482',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'api_key': "67684b4d7e03d265060213mqa5cf26a",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? latitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.lat''',
      ));
  static String? longitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.lon''',
      ));
  static String? district(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.address.state_district''',
      ));
  static String? suburb(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.address.suburb''',
      ));
  static String? city(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.address.city''',
      ));
  static String? province(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.address.state''',
      ));
}

class GetCoordinatesSearchCall {
  static Future<ApiCallResponse> call({
    String? q = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'Get Coordinates Search',
      apiUrl:
          'https://geocode.maps.co/search?q=${q}&api_key=6b0c4d1778c92906783818dby36d482',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'api_key': "67684b4d7e03d265060213mqa5cf26a",
        'q': q,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? latitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].lat''',
      ));
  static String? longitude(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[0].lon''',
      ));
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}

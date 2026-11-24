import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/components/list_containers_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_radio_button.dart';
import '/flutter_flow/flutter_flow_static_map.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'package:mapbox_search/mapbox_search.dart' as mapbox;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'farmer_registration_page_model.dart';
export 'farmer_registration_page_model.dart';

/// DSL page FarmerRegistrationPage
class FarmerRegistrationPageWidget extends StatefulWidget {
  const FarmerRegistrationPageWidget({super.key});

  static String routeName = 'FarmerRegistrationPage';
  static String routePath = '/farmer-registration';

  @override
  State<FarmerRegistrationPageWidget> createState() =>
      _FarmerRegistrationPageWidgetState();
}

class _FarmerRegistrationPageWidgetState
    extends State<FarmerRegistrationPageWidget> with TickerProviderStateMixin {
  late FarmerRegistrationPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FarmerRegistrationPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.provinceID = () {
        if (FFAppState().myProvince == 'Central') {
          return 1;
        } else if (FFAppState().myProvince == 'Copperbelt') {
          return 2;
        } else if (FFAppState().myProvince == 'Eastern') {
          return 3;
        } else if (FFAppState().myProvince == 'Luapula') {
          return 4;
        } else if (FFAppState().myProvince == 'Lusaka') {
          return 5;
        } else if (FFAppState().myProvince == 'Muchinga') {
          return 6;
        } else if (FFAppState().myProvince == 'Northern') {
          return 7;
        } else if (FFAppState().myProvince == 'Northwestern') {
          return 8;
        } else if (FFAppState().myProvince == 'Southern') {
          return 9;
        } else {
          return 10;
        }
      }();
      _model.districtIDs = FFAppState().districtsIDs.toList().cast<int>();
      _model.districtNames = FFAppState().districts.toList().cast<String>();
      safeSetState(() {});
    });

    _model.lookupNrcTextController ??= TextEditingController();
    _model.lookupNrcFocusNode ??= FocusNode();

    _model.lookupNrcMask = MaskTextInputFormatter(
        mask: '######/##/#', initialText: _model.lookupNrcTextController?.text);
    _model.lookupPhoneTextController ??= TextEditingController();
    _model.lookupPhoneFocusNode ??= FocusNode();

    _model.lookupPhoneMask = MaskTextInputFormatter(
        mask: '##########',
        initialText: _model.lookupPhoneTextController?.text);
    _model.newFarmerNrcTextController ??=
        TextEditingController(text: _model.lookupNrcTextController.text);
    _model.newFarmerNrcFocusNode ??= FocusNode();

    _model.newFarmerNrcMask = MaskTextInputFormatter(
        mask: '######/##/#',
        initialText: _model.newFarmerNrcTextController?.text);
    _model.newFarmerPhoneTextController ??=
        TextEditingController(text: _model.lookupPhoneTextController.text);
    _model.newFarmerPhoneFocusNode ??= FocusNode();

    _model.newFarmerPhoneMask = MaskTextInputFormatter(
        mask: '0#########',
        initialText: _model.newFarmerPhoneTextController?.text);
    _model.newFarmerFirstNameTextController ??= TextEditingController();
    _model.newFarmerFirstNameFocusNode ??= FocusNode();

    _model.newFarmerMiddleNameTextController ??= TextEditingController();
    _model.newFarmerMiddleNameFocusNode ??= FocusNode();

    _model.newFarmerSurnameTextController ??= TextEditingController();
    _model.newFarmerSurnameFocusNode ??= FocusNode();

    _model.newFarmerHouseholdHeadTextController ??= TextEditingController();
    _model.newFarmerHouseholdHeadFocusNode ??= FocusNode();

    _model.newFarmerEmailTextController ??= TextEditingController();
    _model.newFarmerEmailFocusNode ??= FocusNode();

    _model.newFarmerNumberTextController ??= TextEditingController();
    _model.newFarmerNumberFocusNode ??= FocusNode();

    _model.newFarmerVillageTextController ??= TextEditingController();
    _model.newFarmerVillageFocusNode ??= FocusNode();

    _model.newFarmerGroupTextController ??= TextEditingController();
    _model.newFarmerGroupFocusNode ??= FocusNode();

    _model.newFarmNameTextController ??= TextEditingController();
    _model.newFarmNameFocusNode ??= FocusNode();

    _model.newFarmVillageTextController ??= TextEditingController();
    _model.newFarmVillageFocusNode ??= FocusNode();

    _model.newFarmLatitudeTextController ??=
        TextEditingController(text: FFAppState().latitude);
    _model.newFarmLatitudeFocusNode ??= FocusNode();

    _model.newFarmLongitudeTextController ??=
        TextEditingController(text: FFAppState().longitude);
    _model.newFarmLongitudeFocusNode ??= FocusNode();

    _model.newFarmLocationDescriptionTextController ??= TextEditingController();
    _model.newFarmLocationDescriptionFocusNode ??= FocusNode();

    animationsMap.addAll({
      'columnOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 300.0.ms,
            duration: 1000.0.ms,
            begin: Offset(0.0, -20.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'rowOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: Offset(0.0, 25.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(60.0),
          child: AppBar(
            backgroundColor: FlutterFlowTheme.of(context).primaryText,
            iconTheme: IconThemeData(color: FlutterFlowTheme.of(context).white),
            automaticallyImplyLeading: true,
            leading: FlutterFlowIconButton(
              borderRadius: 8.0,
              buttonSize: 40.0,
              hoverIconColor: FlutterFlowTheme.of(context).primary,
              icon: Icon(
                Icons.arrow_back,
                color: FlutterFlowTheme.of(context).white,
                size: 22.0,
              ),
              onPressed: () async {
                context.safePop();
              },
            ),
            title: Text(
              FFLocalizations.of(context).getText(
                'kyadrjgh' /* New Farmer */,
              ),
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    fontFamily: 'Helvetica Display Now',
                    color: FlutterFlowTheme.of(context).white,
                    fontSize: 20.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            actions: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 14.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      height: 30.0,
                      decoration: BoxDecoration(
                        color: FFAppState().isConnected
                            ? FlutterFlowTheme.of(context).online
                            : FlutterFlowTheme.of(context).red2,
                        borderRadius: BorderRadius.circular(80.0),
                        border: Border.all(
                          color: FFAppState().isConnected
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).red1,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            10.0, 0.0, 10.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment:
                              (FFMainAxisAlignment.center).flutterValue,
                          children: [
                            Expanded(
                              child: Text(
                                valueOrDefault<String>(
                                  FFAppState().isConnected
                                      ? 'Online'
                                      : 'Offline',
                                  'Offline',
                                ),
                                maxLines: 1,
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: 'Helvetica Display Now',
                                      color: FFAppState().isConnected
                                          ? FlutterFlowTheme.of(context)
                                              .secondary
                                          : FlutterFlowTheme.of(context).red1,
                                      fontSize: 13.0,
                                      letterSpacing: 0.6,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            centerTitle: true,
            elevation: 2.0,
          ),
        ),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            controller: _model.columnScrollController,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      flex: 5,
                      child: Container(
                        width: 44.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: 10.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).red1,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).primaryText,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        width: 10.0,
                        height: 4.0,
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).tertiary,
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 0.0)),
                ),
                Expanded(
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 24.0),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      primary: false,
                      shrinkWrap: true,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 20.0, 0.0, 0.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Text(
                                    FFLocalizations.of(context).getText(
                                      '7u1vvxy9' /* Find the Farmer */,
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          fontFamily: 'Helvetica Display Now',
                                          letterSpacing: 0.4,
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Expanded(
                                    child: Text(
                                      FFLocalizations.of(context).getText(
                                        '0790iro4' /* Search the device records firs... */,
                                      ),
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            fontFamily: 'Helvetica Display Now',
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                            fontSize: 15.0,
                                            letterSpacing: 0.4,
                                            lineHeight: 1.4,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ].divide(SizedBox(height: 6.0)),
                          ),
                        ),
                        if (!FFAppState().isConnected)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 6.0, 0.0, 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).green3,
                                borderRadius: BorderRadius.circular(10.0),
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(12.0),
                                child: Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Icon(
                                      Icons.verified_user,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 18.0,
                                    ),
                                    Expanded(
                                      child: Text(
                                        FFAppState().isConnected
                                            ? 'Lookup checks saved records and ZIAMIS.'
                                            : 'Offline lookup checks farmers saved on this device.',
                                        style: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 14.0,
                                              letterSpacing: 0.4,
                                            ),
                                      ),
                                    ),
                                  ].divide(SizedBox(width: 8.0)),
                                ),
                              ),
                            ),
                          ),
                        if (!_model.registrationOpen!)
                          TextFormField(
                            controller: _model.lookupNrcTextController,
                            focusNode: _model.lookupNrcFocusNode,
                            textCapitalization: TextCapitalization.none,
                            obscureText: false,
                            decoration: InputDecoration(
                              labelText: FFLocalizations.of(context).getText(
                                'h6kxxpsh' /* NRC number */,
                              ),
                              hintText: FFLocalizations.of(context).getText(
                                'irteik39' /* e.g. 123456/78/1 */,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).grey2,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              filled: true,
                              fillColor:
                                  FlutterFlowTheme.of(context).lightGrey3,
                              contentPadding: EdgeInsets.all(14.0),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Helvetica Display Now',
                                  fontSize: 15.0,
                                  letterSpacing: 0.4,
                                ),
                            keyboardType: (FFKeyboardType.text).flutterValue,
                            validator: _model.lookupNrcTextControllerValidator
                                .asValidator(context),
                            inputFormatters: [_model.lookupNrcMask],
                          ),
                        if (_model.phoneSearchEnabled! &&
                            !_model.registrationOpen!)
                          TextFormField(
                            controller: _model.lookupPhoneTextController,
                            focusNode: _model.lookupPhoneFocusNode,
                            obscureText: false,
                            decoration: InputDecoration(
                              labelText: FFLocalizations.of(context).getText(
                                'o6wom1ec' /* Mobile number */,
                              ),
                              hintText: FFLocalizations.of(context).getText(
                                'in2jp6zh' /* 0970000000 */,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).grey2,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              errorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              focusedErrorBorder: OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color(0x00000000),
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              filled: true,
                              fillColor:
                                  FlutterFlowTheme.of(context).lightGrey3,
                              contentPadding: EdgeInsets.all(14.0),
                            ),
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Helvetica Display Now',
                                  fontSize: 15.0,
                                  letterSpacing: 0.4,
                                ),
                            keyboardType: (FFKeyboardType.phone).flutterValue,
                            validator: _model.lookupPhoneTextControllerValidator
                                .asValidator(context),
                            inputFormatters: [_model.lookupPhoneMask],
                          ),
                        if (!_model.phoneSearchEnabled! &&
                            !_model.registrationOpen!)
                          FFButtonWidget(
                            onPressed: () async {
                              if (_model.lookupNrcTextController.text == '') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Enter an NRC number to search',
                                      style: TextStyle(),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                  ),
                                );
                              } else {
                                _model.lookupTried = true;
                                safeSetState(() {});
                                _model.lookupMode = 'NRC';
                                safeSetState(() {});
                                _model.lookingUp = true;
                                safeSetState(() {});
                                if (FFAppState().isConnected) {
                                  _model.nrcLookup = await FarmersGroup
                                      .getFarmersLookupCall
                                      .call(
                                    csrfToken: FFAppState().csrfToken,
                                    jwt: currentAuthenticationToken,
                                    nrc: _model.lookupNrcTextController.text,
                                  );

                                  if ((_model.nrcLookup?.succeeded ?? true)) {
                                    _model.lookingUp = false;
                                    _model.farmerFound =
                                        FarmersGroup.getFarmersLookupCall.found(
                                      (_model.nrcLookup?.jsonBody ?? ''),
                                    )!;
                                    _model.phoneSearchEnabled = true;
                                    safeSetState(() {});
                                  } else {
                                    _model.lookingUp = false;
                                    _model.phoneSearchEnabled = true;
                                    _model.farmerFound = false;
                                    safeSetState(() {});
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Online lookup failed. You can still search saved farmers or continue offline.',
                                          style: TextStyle(),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                  }
                                } else {
                                  _model.findSavedFarmersOffline = await actions
                                      .findSavedFarmerByNrcAndPhone(
                                    _model.lookupNrcTextController.text,
                                    _model.lookupPhoneTextController.text,
                                  );
                                  _model.lookingUp = false;
                                  _model.phoneSearchEnabled = true;
                                  _model.farmerFound =
                                      _model.findSavedFarmersOffline!;
                                  safeSetState(() {});
                                }
                              }

                              safeSetState(() {});
                            },
                            text: _model.lookingUp!
                                ? 'Searching…'
                                : 'Search by NRC',
                            icon: Icon(
                              Icons.search,
                              size: 18.0,
                            ),
                            options: FFButtonOptions(
                              height: 52.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconColor: FlutterFlowTheme.of(context).info,
                              color: FlutterFlowTheme.of(context).primary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context).info,
                                    letterSpacing: 0.6,
                                  ),
                              elevation: 3.0,
                              borderRadius: BorderRadius.circular(12.0),
                              hoverColor:
                                  FlutterFlowTheme.of(context).secondary,
                              hoverTextColor:
                                  FlutterFlowTheme.of(context).white,
                              hoverElevation: 4.0,
                            ),
                          ),
                        if (_model.phoneSearchEnabled! &&
                            !_model.registrationOpen!)
                          FFButtonWidget(
                            onPressed: () async {
                              if (_model.lookupPhoneTextController.text == '') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      'Enter a mobile number to search',
                                      style: TextStyle(
                                        fontFamily: 'Helvetica Display Now',
                                        color: Color(0x00000000),
                                        fontSize: 15.0,
                                      ),
                                    ),
                                    duration: Duration(milliseconds: 4000),
                                  ),
                                );
                              } else {
                                _model.lookupMode = 'Phone';
                                _model.lookupTried = true;
                                safeSetState(() {});
                                if (FFAppState().isConnected) {
                                  _model.phoneLookup = await FarmersGroup
                                      .getFarmersLookupCall
                                      .call(
                                    csrfToken: FFAppState().csrfToken,
                                    jwt: currentAuthenticationToken,
                                    nrc: _model.lookupNrcTextController.text,
                                    phone:
                                        _model.lookupPhoneTextController.text,
                                  );

                                  if ((_model.phoneLookup?.succeeded ?? true)) {
                                    _model.lookingUp = false;
                                    _model.farmerFound = FarmersGroup
                                                    .getFarmersLookupCall
                                                    .farmerUID(
                                                  (_model.phoneLookup
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                null &&
                                            FarmersGroup.getFarmersLookupCall
                                                    .farmerUID(
                                                  (_model.phoneLookup
                                                          ?.jsonBody ??
                                                      ''),
                                                ) !=
                                                ''
                                        ? true
                                        : false;
                                    safeSetState(() {});
                                    if (_model.farmerFound) {
                                      _model.outcome = FarmersGroup
                                          .getFarmersLookupCall
                                          .outcome(
                                        (_model.phoneLookup?.jsonBody ?? ''),
                                      );
                                      safeSetState(() {});
                                    } else {
                                      _model.registrationOpen = true;
                                      safeSetState(() {});
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Lookup failed. You can continue with a farmer registration.',
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color: Color(0x00000000),
                                              fontSize: 15.0,
                                            ),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                    }
                                  } else {
                                    _model.registrationOpen = true;
                                    safeSetState(() {});
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Online lookup failed. You can continue with a local farmer registration.',
                                          style: TextStyle(
                                            fontFamily: 'Helvetica Display Now',
                                            color: Color(0x00000000),
                                            fontSize: 15.0,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                  }
                                } else {
                                  _model.findSavedFarmersOfflinePhone =
                                      await actions
                                          .findSavedFarmerByNrcAndPhone(
                                    _model.lookupNrcTextController.text,
                                    _model.lookupPhoneTextController.text,
                                  );
                                  _model.lookingUp = false;
                                  _model.farmerFound =
                                      _model.findSavedFarmersOfflinePhone!;
                                  safeSetState(() {});
                                  if (_model.farmerFound) {
                                    _model.outcome = 'match';
                                    safeSetState(() {});
                                  } else {
                                    _model.registrationOpen = true;
                                    safeSetState(() {});
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'Lookup failed. You can continue with a farmer registration.',
                                          style: TextStyle(
                                            fontFamily: 'Helvetica Display Now',
                                            color: Color(0x00000000),
                                            fontSize: 15.0,
                                          ),
                                        ),
                                        duration: Duration(milliseconds: 4000),
                                      ),
                                    );
                                  }
                                }
                              }

                              safeSetState(() {});
                            },
                            text: FFLocalizations.of(context).getText(
                              'tihywy9h' /* Search by Phone */,
                            ),
                            icon: Icon(
                              Icons.search,
                              size: 18.0,
                            ),
                            options: FFButtonOptions(
                              height: 52.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              iconColor: FlutterFlowTheme.of(context).info,
                              color: FlutterFlowTheme.of(context).primary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context).info,
                                    letterSpacing: 0.6,
                                  ),
                              elevation: 3.0,
                              borderRadius: BorderRadius.circular(12.0),
                              hoverColor:
                                  FlutterFlowTheme.of(context).secondary,
                              hoverTextColor:
                                  FlutterFlowTheme.of(context).white,
                              hoverElevation: 4.0,
                            ),
                          ),
                        if (_model.farmerFound)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 6.0, 0.0, 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: _model.outcome == 'phone_mismatch'
                                    ? FlutterFlowTheme.of(context).red3
                                    : FlutterFlowTheme.of(context).green3,
                                borderRadius: BorderRadius.circular(10.0),
                                border: Border.all(
                                  color: _model.outcome == 'phone_mismatch'
                                      ? Color(0xFFE42727)
                                      : FlutterFlowTheme.of(context).primary,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(14.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Icon(
                                          Icons.check_circle,
                                          color:
                                              _model.outcome == 'phone_mismatch'
                                                  ? Color(0xFFE42727)
                                                  : FlutterFlowTheme.of(context)
                                                      .primary,
                                          size: 15.0,
                                        ),
                                        Text(
                                          FFLocalizations.of(context).getText(
                                            '5jh40yv8' /* Farmer found */,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .titleMedium
                                              .override(
                                                fontFamily:
                                                    'Helvetica Display Now',
                                                fontSize: 16.0,
                                                letterSpacing: 0.4,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 4.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              valueOrDefault<String>(
                                                () {
                                                  if (_model
                                                          .phoneSearchEnabled ==
                                                      true) {
                                                    return 'A saved farmer record matches your search. Search by phone to confirm if the records match.';
                                                  } else if ((_model
                                                              .phoneSearchEnabled ==
                                                          true) &&
                                                      (_model.outcome ==
                                                          'phone_mismatch')) {
                                                    return 'A saved farmer record matches your search. However, the phone number you entered does not match this farmer\'s records.';
                                                  } else {
                                                    return 'A saved farmer record matches both the NRC and phone number you entered.';
                                                  }
                                                }(),
                                                'A saved farmer record matches both the NRC and phone number you entered.',
                                              ),
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.4,
                                                        lineHeight: 1.5,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        FFButtonWidget(
                                          onPressed: () async {
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                  'Farmer record is available in the saved farmer list',
                                                  style: TextStyle(),
                                                ),
                                                duration: Duration(
                                                    milliseconds: 4000),
                                              ),
                                            );
                                          },
                                          text: valueOrDefault<String>(
                                            _model.outcome == 'phone_mismatch'
                                                ? 'Fix Record Mismatch'
                                                : 'Open Farmer Record',
                                            'Open Farmer Record',
                                          ),
                                          options: FFButtonOptions(
                                            height: 45.0,
                                            padding: EdgeInsets.all(12.0),
                                            iconPadding: EdgeInsets.all(12.0),
                                            color: _model.outcome ==
                                                    'phone_mismatch'
                                                ? Color(0xFFE42727)
                                                : FlutterFlowTheme.of(context)
                                                    .primary,
                                            textStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelLarge
                                                    .override(
                                                      fontFamily:
                                                          'Helvetica Display Now',
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .info,
                                                      fontSize: 15.0,
                                                      letterSpacing: 0.4,
                                                    ),
                                            elevation: 3.0,
                                            borderRadius:
                                                BorderRadius.circular(8.0),
                                            hoverColor:
                                                FlutterFlowTheme.of(context)
                                                    .secondary,
                                            hoverTextColor:
                                                FlutterFlowTheme.of(context)
                                                    .white,
                                            hoverElevation: 4.0,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ].divide(SizedBox(height: 10.0)),
                                ),
                              ),
                            ),
                          ),
                        if (!_model.farmerFound &&
                            _model.lookupTried! &&
                            !_model.lookingUp!)
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 6.0, 0.0, 8.0),
                            child: Container(
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).lightGrey2,
                                borderRadius: BorderRadius.circular(10.0),
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).grey2,
                                  width: 1.0,
                                ),
                              ),
                              child: Padding(
                                padding: EdgeInsets.all(14.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.start).flutterValue,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          (FFMainAxisAlignment.start)
                                              .flutterValue,
                                      crossAxisAlignment:
                                          (FFCrossAxisAlignment.center)
                                              .flutterValue,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          FFLocalizations.of(context).getText(
                                            'psjk2h29' /* No Farmer found */,
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .titleMedium
                                              .override(
                                                fontFamily:
                                                    'Helvetica Display Now',
                                                fontSize: 16.0,
                                                letterSpacing: 0.4,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 8.0)),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 4.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Expanded(
                                            child: Text(
                                              _model.lookupMode == 'NRC'
                                                  ? 'No saved or ZIAMIS record matched this NRC. Search by mobile number before adding a new farmer.'
                                                  : 'No saved or ZIAMIS record matched this mobile number. You can start a new registration.',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.4,
                                                        lineHeight: 1.5,
                                                      ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ].divide(SizedBox(height: 10.0)),
                                ),
                              ),
                            ),
                          ),
                        if (_model.registrationOpen ?? true)
                          Column(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment:
                                (FFMainAxisAlignment.start).flutterValue,
                            crossAxisAlignment:
                                (FFCrossAxisAlignment.center).flutterValue,
                            textBaseline: TextBaseline.alphabetic,
                            children: [
                              Divider(
                                thickness: 1.0,
                                color: FlutterFlowTheme.of(context).grey2,
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 16.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 6.0),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          Text(
                                            FFLocalizations.of(context).getText(
                                              '4bb8rc0o' /* Farmer Registration */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .titleMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  letterSpacing: 0.4,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              'ww60o29q' /* Enter the farmer’s personal an... */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.0,
                                                  letterSpacing: 0.4,
                                                  lineHeight: 1.5,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ].divide(SizedBox(height: 6.0)),
                                ),
                              ),
                              Form(
                                key: _model.formKey,
                                autovalidateMode: AutovalidateMode.disabled,
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 16.0),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        (FFMainAxisAlignment.start)
                                            .flutterValue,
                                    crossAxisAlignment:
                                        (FFCrossAxisAlignment.center)
                                            .flutterValue,
                                    textBaseline: TextBaseline.alphabetic,
                                    children: [
                                      TextFormField(
                                        controller:
                                            _model.newFarmerNrcTextController,
                                        focusNode: _model.newFarmerNrcFocusNode,
                                        textCapitalization:
                                            TextCapitalization.none,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            'v6ncapxa' /* NRC number * */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'z8th5trg' /* 123456/78/1 */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE42727),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE42727),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          contentPadding: EdgeInsets.all(14.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerNrcTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          _model.newFarmerNrcMask
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.newFarmerPhoneTextController,
                                        focusNode:
                                            _model.newFarmerPhoneFocusNode,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            't6lovc2w' /* Mobile number * */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'fkbuhtq7' /* +260 97 000 0000 */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE42727),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0xFFE42727),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          contentPadding: EdgeInsets.all(14.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        maxLines: null,
                                        keyboardType:
                                            (FFKeyboardType.phone).flutterValue,
                                        validator: _model
                                            .newFarmerPhoneTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          _model.newFarmerPhoneMask
                                        ],
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerFirstNameTextController,
                                        focusNode:
                                            _model.newFarmerFirstNameFocusNode,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            'ws3xxvgj' /* First name */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'ztyx0bu2' /* First name */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          contentPadding: EdgeInsets.all(14.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerFirstNameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .words),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerMiddleNameTextController,
                                        focusNode:
                                            _model.newFarmerMiddleNameFocusNode,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            '4e7of9dg' /* Middle name */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'bhma05w7' /* Optional */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          contentPadding: EdgeInsets.all(14.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerMiddleNameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .words),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerSurnameTextController,
                                        focusNode:
                                            _model.newFarmerSurnameFocusNode,
                                        textCapitalization:
                                            TextCapitalization.words,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            '528om46p' /* Surname * */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            '028xzisx' /* Surname */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: Color(0x00000000),
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                          contentPadding: EdgeInsets.all(14.0),
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerSurnameTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .words),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerHouseholdHeadTextController,
                                        focusNode: _model
                                            .newFarmerHouseholdHeadFocusNode,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            'mfe40mg7' /* Household head name */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'l7ytiid0' /* Full name */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 15.0,
                                        ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerHouseholdHeadTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .sentences),
                                              );
                                            }),
                                        ],
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.newFarmerEmailTextController,
                                        focusNode:
                                            _model.newFarmerEmailFocusNode,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            'jpog3038' /* Email */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'rt5r0k6j' /* name@example.com */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 15.0,
                                        ),
                                        maxLines: null,
                                        keyboardType:
                                            (FFKeyboardType.emailAddress)
                                                .flutterValue,
                                        validator: _model
                                            .newFarmerEmailTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      Align(
                                        alignment:
                                            AlignmentDirectional(0.0, 0.0),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              (FFMainAxisAlignment.start)
                                                  .flutterValue,
                                          crossAxisAlignment:
                                              (FFCrossAxisAlignment.start)
                                                  .flutterValue,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            Align(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: FlutterFlowRadioButton(
                                                options: [
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'an6ifwri' /* Male */,
                                                  ),
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                    'm81c26fp' /* Female */,
                                                  )
                                                ].toList(),
                                                onChanged: (val) async {
                                                  safeSetState(() {});
                                                  _model.male =
                                                      _model.radioGroupValue ==
                                                          'Male';
                                                  safeSetState(() {});
                                                },
                                                controller: _model
                                                        .radioGroupValueController ??=
                                                    FormFieldController<String>(
                                                        _model.male!
                                                            ? 'Male'
                                                            : 'Female'),
                                                optionHeight: 32.0,
                                                textStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .primaryText,
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.4,
                                                        ),
                                                textPadding:
                                                    EdgeInsetsDirectional
                                                        .fromSTEB(0.0, 0.0,
                                                            12.0, 0.0),
                                                buttonPosition:
                                                    RadioButtonPosition.left,
                                                direction: Axis.horizontal,
                                                radioButtonColor:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                inactiveRadioButtonColor:
                                                    FlutterFlowTheme.of(context)
                                                        .secondaryText,
                                                toggleable: false,
                                                horizontalAlignment:
                                                    WrapAlignment.start,
                                                verticalAlignment:
                                                    WrapCrossAlignment.start,
                                              ),
                                            ),
                                          ].divide(SizedBox(height: 6.0)),
                                        ),
                                      ),
                                      Container(
                                        width: double.infinity,
                                        height: 49.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                          border: Border.all(
                                            color: FlutterFlowTheme.of(context)
                                                .grey3,
                                            width: 1.0,
                                          ),
                                        ),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            final _datePickedDate =
                                                await showDatePicker(
                                              context: context,
                                              initialDate: getCurrentTimestamp,
                                              firstDate: DateTime(1900),
                                              lastDate: (getCurrentTimestamp ??
                                                  DateTime(2050)),
                                              builder: (context, child) {
                                                return wrapInMaterialDatePickerTheme(
                                                  context,
                                                  child!,
                                                  headerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  headerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .info,
                                                  headerTextStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .headlineLarge
                                                          .override(
                                                            fontFamily:
                                                                'Helvetica Display Now',
                                                            fontSize: 32.0,
                                                            letterSpacing: 0.0,
                                                            fontWeight:
                                                                FontWeight.w600,
                                                          ),
                                                  pickerBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .secondaryBackground,
                                                  pickerForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  selectedDateTimeBackgroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primary,
                                                  selectedDateTimeForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .grey2,
                                                  actionButtonForegroundColor:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .primaryText,
                                                  iconSize: 20.0,
                                                );
                                              },
                                            );

                                            if (_datePickedDate != null) {
                                              safeSetState(() {
                                                _model.datePicked = DateTime(
                                                  _datePickedDate.year,
                                                  _datePickedDate.month,
                                                  _datePickedDate.day,
                                                );
                                              });
                                            } else if (_model.datePicked !=
                                                null) {
                                              safeSetState(() {
                                                _model.datePicked =
                                                    getCurrentTimestamp;
                                              });
                                            }
                                            _model.dateOfBirth =
                                                _model.datePicked;
                                            safeSetState(() {});
                                          },
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                (FFMainAxisAlignment
                                                        .spaceBetween)
                                                    .flutterValue,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  valueOrDefault<String>(
                                                    functions
                                                        .formatDateToDDMMYYYY(
                                                            _model.dateOfBirth),
                                                    'DD / MM / YYYY',
                                                  ),
                                                  style: FlutterFlowTheme.of(
                                                          context)
                                                      .labelLarge
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondaryText,
                                                        fontSize: 15.0,
                                                        letterSpacing: 0.4,
                                                      ),
                                                ),
                                              ),
                                              Icon(
                                                Icons.calendar_month,
                                                color:
                                                    _model.dateOfBirth != null
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .primary
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .secondaryText,
                                                size: 18.0,
                                              ),
                                            ]
                                                .addToStart(
                                                    SizedBox(width: 12.0))
                                                .addToEnd(
                                                    SizedBox(width: 12.0)),
                                          ),
                                        ),
                                      ),
                                      FlutterFlowDropDown<String>(
                                        controller: _model
                                                .newFarmerTypeValueController ??=
                                            FormFieldController<String>(null),
                                        options: [
                                          FFLocalizations.of(context).getText(
                                            'ozfwp5t8' /* Small-scale */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            'yvj8i7v8' /* Commercial */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            '588lh196' /* Lead farmer */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            'jclskasa' /* Other */,
                                          )
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.newFarmerTypeValue = val),
                                        height: 54.0,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          'ee9j0qz1' /* Select farmer type */,
                                        ),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 22.0,
                                        ),
                                        fillColor: FlutterFlowTheme.of(context)
                                            .lightGrey3,
                                        elevation: 2.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context).grey2,
                                        borderWidth: 1.0,
                                        borderRadius: 10.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: false,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'ehxh0dj9' /* Farmer type * */,
                                        ),
                                        labelTextStyle: TextStyle(),
                                      ),
                                      FlutterFlowDropDown<String>(
                                        controller: _model
                                                .newFarmerAgeGroupValueController ??=
                                            FormFieldController<String>(null),
                                        options: [
                                          FFLocalizations.of(context).getText(
                                            '3k6261zi' /* Youth (18-35) */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            'h5ehjgdd' /* Adult (36-59) */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            '2ztzywxm' /* Senior (60+) */,
                                          )
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.newFarmerAgeGroupValue =
                                                val),
                                        height: 54.0,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          '0u1glrqq' /* Select age group */,
                                        ),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 22.0,
                                        ),
                                        fillColor: FlutterFlowTheme.of(context)
                                            .lightGrey3,
                                        elevation: 2.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context).grey2,
                                        borderWidth: 1.0,
                                        borderRadius: 10.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: false,
                                        isMultiSelect: false,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'pcyx4gbd' /* Farmer type * */,
                                        ),
                                        labelTextStyle: TextStyle(),
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerNumberTextController,
                                        focusNode:
                                            _model.newFarmerNumberFocusNode,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            '7vjrhsjn' /* Farmer number */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            '2uo4rgm4' /* Assigned farmer number */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 15.0,
                                        ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerNumberTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller: _model
                                            .newFarmerVillageTextController,
                                        focusNode:
                                            _model.newFarmerVillageFocusNode,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            'doe5e17v' /* Village */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'bikkqtug' /* Village name */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 15.0,
                                        ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerVillageTextControllerValidator
                                            .asValidator(context),
                                      ),
                                      TextFormField(
                                        controller:
                                            _model.newFarmerGroupTextController,
                                        focusNode:
                                            _model.newFarmerGroupFocusNode,
                                        textCapitalization:
                                            TextCapitalization.sentences,
                                        obscureText: false,
                                        decoration: InputDecoration(
                                          labelText: FFLocalizations.of(context)
                                              .getText(
                                            '05k3ojkp' /* Farmer group/cooperative */,
                                          ),
                                          hintText: FFLocalizations.of(context)
                                              .getText(
                                            'j2a4tvp1' /* Group name */,
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          errorBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          focusedErrorBorder:
                                              OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .red1,
                                              width: 1.0,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(10.0),
                                          ),
                                          filled: true,
                                          fillColor:
                                              FlutterFlowTheme.of(context)
                                                  .lightGrey3,
                                        ),
                                        style: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontWeight: FontWeight.normal,
                                          fontSize: 15.0,
                                        ),
                                        maxLines: null,
                                        validator: _model
                                            .newFarmerGroupTextControllerValidator
                                            .asValidator(context),
                                        inputFormatters: [
                                          if (!isAndroid && !isiOS)
                                            TextInputFormatter.withFunction(
                                                (oldValue, newValue) {
                                              return TextEditingValue(
                                                selection: newValue.selection,
                                                text: newValue.text
                                                    .toCapitalization(
                                                        TextCapitalization
                                                            .sentences),
                                              );
                                            }),
                                        ],
                                      ),
                                      FlutterFlowDropDown<String>(
                                        controller: _model
                                                .newFarmerBlockValueController ??=
                                            FormFieldController<String>(null),
                                        options: [
                                          FFLocalizations.of(context).getText(
                                            '5do8t5gc' /* Chibombo */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            '3v00gutn' /* Chitanda */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            '06d7zidm' /* Mungwi */,
                                          )
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.newFarmerBlockValue = val),
                                        height: 54.0,
                                        searchHintTextStyle: TextStyle(
                                          fontFamily: 'Helvetica Display Now',
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          fontSize: 14.0,
                                        ),
                                        searchTextStyle: TextStyle(),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          'fds27lgj' /* Select agricultural block */,
                                        ),
                                        searchHintText:
                                            FFLocalizations.of(context).getText(
                                          's0skkwqo' /* Search... */,
                                        ),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 16.0,
                                        ),
                                        fillColor: FlutterFlowTheme.of(context)
                                            .lightGrey3,
                                        elevation: 2.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context).grey2,
                                        borderWidth: 1.0,
                                        borderRadius: 10.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: true,
                                        isMultiSelect: false,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'v5q4uvmk' /* Home veterinary camp * */,
                                        ),
                                        labelTextStyle: TextStyle(),
                                      ),
                                      FlutterFlowDropDown<String>(
                                        controller: _model
                                                .newFarmerVetCampValueController ??=
                                            FormFieldController<String>(null),
                                        options: [
                                          FFLocalizations.of(context).getText(
                                            '9r7ivupp' /* Camp 1 - Chibombo */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            'fp553s86' /* Camp 2 - Lusaka */,
                                          ),
                                          FFLocalizations.of(context).getText(
                                            '170m6k3e' /* Camp 3 - Chongwe */,
                                          )
                                        ],
                                        onChanged: (val) => safeSetState(() =>
                                            _model.newFarmerVetCampValue = val),
                                        height: 54.0,
                                        searchTextStyle: TextStyle(),
                                        textStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              fontSize: 15.0,
                                              letterSpacing: 0.4,
                                            ),
                                        hintText:
                                            FFLocalizations.of(context).getText(
                                          'cbhc7iob' /* Select veterinary camp */,
                                        ),
                                        icon: Icon(
                                          Icons.keyboard_arrow_down_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 16.0,
                                        ),
                                        fillColor: FlutterFlowTheme.of(context)
                                            .lightGrey3,
                                        elevation: 2.0,
                                        borderColor:
                                            FlutterFlowTheme.of(context).grey2,
                                        borderWidth: 1.0,
                                        borderRadius: 10.0,
                                        margin: EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                        hidesUnderline: true,
                                        isOverButton: false,
                                        isSearchable: true,
                                        isMultiSelect: false,
                                        labelText:
                                            FFLocalizations.of(context).getText(
                                          'zibqmxhq' /* Home veterinary camp * */,
                                        ),
                                        labelTextStyle: TextStyle(),
                                      ),
                                      Text(
                                        FFLocalizations.of(context).getText(
                                          'ekhyea5q' /* Farm Details */,
                                        ),
                                        style: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontSize: 18.0,
                                              letterSpacing: 0.4,
                                              fontWeight: FontWeight.bold,
                                            ),
                                      ),
                                      Column(
                                        mainAxisSize: MainAxisSize.max,
                                        children: [
                                          TextFormField(
                                            controller: _model
                                                .newFarmNameTextController,
                                            focusNode:
                                                _model.newFarmNameFocusNode,
                                            textCapitalization:
                                                TextCapitalization.sentences,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '0lhq10cl' /* Farm name * */,
                                              ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'u6vczmg1' /* Farm name */,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .grey2,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .lightGrey3,
                                              hoverColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.0,
                                            ),
                                            maxLines: null,
                                            validator: _model
                                                .newFarmNameTextControllerValidator
                                                .asValidator(context),
                                            inputFormatters: [
                                              if (!isAndroid && !isiOS)
                                                TextInputFormatter.withFunction(
                                                    (oldValue, newValue) {
                                                  return TextEditingValue(
                                                    selection:
                                                        newValue.selection,
                                                    text: newValue.text
                                                        .toCapitalization(
                                                            TextCapitalization
                                                                .sentences),
                                                  );
                                                }),
                                            ],
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmVillageTextController,
                                            focusNode:
                                                _model.newFarmVillageFocusNode,
                                            textCapitalization:
                                                TextCapitalization.sentences,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '0uvlk8ub' /* Farm village * */,
                                              ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'l57fwxsc' /* Village name */,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .grey2,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .lightGrey3,
                                              hoverColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.0,
                                            ),
                                            maxLines: null,
                                            validator: _model
                                                .newFarmVillageTextControllerValidator
                                                .asValidator(context),
                                            inputFormatters: [
                                              if (!isAndroid && !isiOS)
                                                TextInputFormatter.withFunction(
                                                    (oldValue, newValue) {
                                                  return TextEditingValue(
                                                    selection:
                                                        newValue.selection,
                                                    text: newValue.text
                                                        .toCapitalization(
                                                            TextCapitalization
                                                                .sentences),
                                                  );
                                                }),
                                            ],
                                          ),
                                          if ((FFAppState().latitude !=
                                                      '') &&
                                              (FFAppState().longitude != ''))
                                            Row(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Expanded(
                                                  child: Container(
                                                    width: double.infinity,
                                                    height: 205.0,
                                                    child: Stack(
                                                      children: [
                                                        Column(
                                                          mainAxisSize:
                                                              MainAxisSize.max,
                                                          children: [
                                                            ClipRRect(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          14.0),
                                                              child: Container(
                                                                width: double
                                                                    .infinity,
                                                                height: 200.0,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              14.0),
                                                                  shape: BoxShape
                                                                      .rectangle,
                                                                  border: Border
                                                                      .all(
                                                                    color: FlutterFlowTheme.of(
                                                                            context)
                                                                        .grey2,
                                                                    width: 1.0,
                                                                  ),
                                                                ),
                                                                child: Padding(
                                                                  padding:
                                                                      EdgeInsets
                                                                          .all(
                                                                              6.0),
                                                                  child:
                                                                      FlutterFlowStaticMap(
                                                                    location: functions.convertToLatLng(
                                                                        functions.jsonStringToDouble(FFAppState()
                                                                            .latitude),
                                                                        functions
                                                                            .jsonStringToDouble(FFAppState().longitude)),
                                                                    apiKey:
                                                                        'pk.eyJ1IjoiY29sb3J6MTIzIiwiYSI6ImNtM3k1a3NndjFqcHYyanM5bzk5dDB3NnkifQ.yq5pXsnOneMNIqse800SvA',
                                                                    style: mapbox
                                                                        .MapBoxStyle
                                                                        .Streets,
                                                                    width: double
                                                                        .infinity,
                                                                    height: double
                                                                        .infinity,
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10.0),
                                                                    markerColor:
                                                                        FlutterFlowTheme.of(context)
                                                                            .info,
                                                                    zoom: 17,
                                                                    tilt: 0,
                                                                    rotation: 0,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ).animateOnPageLoad(
                                                            animationsMap[
                                                                'columnOnPageLoadAnimation']!),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional(
                                                                  0.79, 0.76),
                                                          child: FFButtonWidget(
                                                            onPressed:
                                                                () async {
                                                              currentUserLocationValue =
                                                                  await getCurrentUserLocation(
                                                                      defaultLocation:
                                                                          LatLng(
                                                                              0.0,
                                                                              0.0));
                                                              _model.getCoordinates =
                                                                  await GetCoordinatesReverseCall
                                                                      .call(
                                                                latitude: functions
                                                                    .getLatitudeAsString(
                                                                        currentUserLocationValue!
                                                                            .toString()),
                                                                longitude: functions
                                                                    .getLongitudeAsString(
                                                                        currentUserLocationValue!
                                                                            .toString()),
                                                              );

                                                              if ((_model
                                                                      .getCoordinates
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                FFAppState()
                                                                        .latitude =
                                                                    GetCoordinatesReverseCall
                                                                        .latitude(
                                                                  (_model.getCoordinates
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )!;
                                                                FFAppState()
                                                                        .longitude =
                                                                    GetCoordinatesReverseCall
                                                                        .longitude(
                                                                  (_model.getCoordinates
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                )!;
                                                                safeSetState(
                                                                    () {});
                                                                safeSetState(
                                                                    () {
                                                                  _model.newFarmLatitudeTextController
                                                                          ?.text =
                                                                      FFAppState()
                                                                          .latitude;
                                                                });
                                                                safeSetState(
                                                                    () {
                                                                  _model.newFarmLongitudeTextController
                                                                          ?.text =
                                                                      FFAppState()
                                                                          .longitude;
                                                                });
                                                              } else {
                                                                ScaffoldMessenger.of(
                                                                        context)
                                                                    .showSnackBar(
                                                                  SnackBar(
                                                                    content:
                                                                        Text(
                                                                      'You must be online to get coordinates. Manually enter the latitude and lomgitude while offline.',
                                                                      style:
                                                                          TextStyle(
                                                                        fontFamily:
                                                                            'Helvetica Display Now',
                                                                        color: Color(
                                                                            0x00000000),
                                                                        fontSize:
                                                                            15.0,
                                                                      ),
                                                                    ),
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            4000),
                                                                  ),
                                                                );
                                                              }

                                                              safeSetState(
                                                                  () {});
                                                            },
                                                            text: FFLocalizations
                                                                    .of(context)
                                                                .getText(
                                                              'oc70j3g5' /* Get Coordinates */,
                                                            ),
                                                            icon: Icon(
                                                              Icons.map,
                                                              size: 15.0,
                                                            ),
                                                            options:
                                                                FFButtonOptions(
                                                              width: 135.0,
                                                              height: 40.0,
                                                              padding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          24.0,
                                                                          4.0,
                                                                          24.0,
                                                                          4.0),
                                                              iconPadding:
                                                                  EdgeInsetsDirectional
                                                                      .fromSTEB(
                                                                          0.0,
                                                                          0.0,
                                                                          0.0,
                                                                          0.0),
                                                              color: FlutterFlowTheme
                                                                      .of(context)
                                                                  .primaryText,
                                                              textStyle:
                                                                  FlutterFlowTheme.of(
                                                                          context)
                                                                      .titleSmall
                                                                      .override(
                                                                        fontFamily:
                                                                            'Helvetica Display Now',
                                                                        color: FlutterFlowTheme.of(context)
                                                                            .white,
                                                                        fontSize:
                                                                            13.0,
                                                                        letterSpacing:
                                                                            0.4,
                                                                      ),
                                                              elevation: 1.0,
                                                              borderSide:
                                                                  BorderSide(
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .grey2,
                                                                width: 1.0,
                                                              ),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          30.0),
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmLatitudeTextController,
                                            focusNode:
                                                _model.newFarmLatitudeFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmLatitudeTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                FFAppState().latitude = _model
                                                    .newFarmLatitudeTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '6ynft5av' /* Farm latitude */,
                                              ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '4p183alw' /* e.g. -15.4167 */,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .grey2,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .lightGrey3,
                                              hoverColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.0,
                                            ),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.number)
                                                    .flutterValue,
                                            validator: _model
                                                .newFarmLatitudeTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmLongitudeTextController,
                                            focusNode: _model
                                                .newFarmLongitudeFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmLongitudeTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                FFAppState().longitude = _model
                                                    .newFarmLongitudeTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'b96o2put' /* Farm longitude * */,
                                              ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '7g3jjpyv' /* e.g. 28.2833 */,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .grey2,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .lightGrey3,
                                              hoverColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.0,
                                            ),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.number)
                                                    .flutterValue,
                                            validator: _model
                                                .newFarmLongitudeTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmLocationDescriptionTextController,
                                            focusNode: _model
                                                .newFarmLocationDescriptionFocusNode,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'v1uqyan2' /* Farm location description */,
                                              ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'h1qmqf4r' /* Landmark or directions */,
                                              ),
                                              enabledBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .grey2,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .primary,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              errorBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              focusedErrorBorder:
                                                  OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .red1,
                                                  width: 1.0,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(10.0),
                                              ),
                                              filled: true,
                                              fillColor:
                                                  FlutterFlowTheme.of(context)
                                                      .lightGrey3,
                                              hoverColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryBackground,
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.0,
                                            ),
                                            maxLines: null,
                                            validator: _model
                                                .newFarmLocationDescriptionTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Expanded(
                                                child: FFButtonWidget(
                                                  onPressed: () async {
                                                    _model.addToFarms(<String,
                                                        String?>{
                                                      'uuid': random_data
                                                          .randomString(
                                                        10,
                                                        20,
                                                        true,
                                                        true,
                                                        true,
                                                      ),
                                                      'name': _model
                                                          .newFarmNameTextController
                                                          .text,
                                                      'village': _model
                                                          .newFarmVillageTextController
                                                          .text,
                                                      'latitude': _model
                                                          .newFarmLatitudeTextController
                                                          .text,
                                                      'longitude': _model
                                                          .newFarmLongitudeTextController
                                                          .text,
                                                      'location_description': _model
                                                          .newFarmLocationDescriptionTextController
                                                          .text,
                                                    });
                                                    safeSetState(() {});
                                                    safeSetState(() {
                                                      _model
                                                          .newFarmNameTextController
                                                          ?.clear();
                                                      _model
                                                          .newFarmVillageTextController
                                                          ?.clear();
                                                      _model
                                                          .newFarmLatitudeTextController
                                                          ?.clear();
                                                      _model
                                                          .newFarmLongitudeTextController
                                                          ?.clear();
                                                      _model
                                                          .newFarmLocationDescriptionTextController
                                                          ?.clear();
                                                    });
                                                  },
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    'qhw18szp' /* Add Farm */,
                                                  ),
                                                  icon: Icon(
                                                    Icons.add,
                                                    size: 18.0,
                                                  ),
                                                  options: FFButtonOptions(
                                                    height: 52.0,
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    iconColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .info,
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .labelLarge
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .info,
                                                          letterSpacing: 0.6,
                                                        ),
                                                    elevation: 1.0,
                                                    borderSide: BorderSide(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .grey2,
                                                      width: 1.5,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            80.0),
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primaryText,
                                                    hoverTextColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .primary,
                                                    hoverElevation: 2.0,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          if (_model.farms.isNotEmpty)
                                            Column(
                                              mainAxisSize: MainAxisSize.max,
                                              children: [
                                                Row(
                                                  mainAxisSize:
                                                      MainAxisSize.max,
                                                  mainAxisAlignment:
                                                      (FFMainAxisAlignment
                                                              .center)
                                                          .flutterValue,
                                                  children: [
                                                    Text(
                                                      'Farms (${_model.farms.length.toString()})',
                                                      style: FlutterFlowTheme
                                                              .of(context)
                                                          .titleSmall
                                                          .override(
                                                            fontFamily:
                                                                'Helvetica Display Now',
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            fontSize: 16.0,
                                                            letterSpacing: 0.4,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                    ),
                                                  ],
                                                ),
                                                Expanded(
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.max,
                                                    mainAxisAlignment:
                                                        (FFMainAxisAlignment
                                                                .center)
                                                            .flutterValue,
                                                    children: [
                                                      Expanded(
                                                        child: wrapWithModel(
                                                          model: _model
                                                              .listContainersModel,
                                                          updateCallback: () =>
                                                              safeSetState(
                                                                  () {}),
                                                          updateOnChange: true,
                                                          child:
                                                              ListContainersWidget(
                                                            listData:
                                                                _model.farms,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ].divide(SizedBox(height: 12.0)),
                                            ),
                                        ]
                                            .divide(SizedBox(height: 16.0))
                                            .addToEnd(SizedBox(height: 12.0)),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.max,
                                        mainAxisAlignment:
                                            (FFMainAxisAlignment.spaceBetween)
                                                .flutterValue,
                                        children: [
                                          Theme(
                                            data: ThemeData(
                                              checkboxTheme: CheckboxThemeData(
                                                visualDensity:
                                                    VisualDensity.compact,
                                                materialTapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          4.0),
                                                ),
                                              ),
                                              unselectedWidgetColor:
                                                  FlutterFlowTheme.of(context)
                                                      .grey2,
                                            ),
                                            child: Checkbox(
                                              value: _model.checkboxValue ??=
                                                  _model.consent,
                                              onChanged: (newValue) async {
                                                safeSetState(() => _model
                                                    .checkboxValue = newValue!);
                                                if (newValue!) {
                                                  _model.consent = true;
                                                  safeSetState(() {});
                                                } else {
                                                  _model.consent = false;
                                                  safeSetState(() {});
                                                }
                                              },
                                              side:
                                                  (FlutterFlowTheme.of(context)
                                                              .grey2 !=
                                                          null)
                                                      ? BorderSide(
                                                          width: 2,
                                                          color: FlutterFlowTheme
                                                                  .of(context)
                                                              .grey2,
                                                        )
                                                      : null,
                                              activeColor:
                                                  FlutterFlowTheme.of(context)
                                                      .alternate,
                                              checkColor:
                                                  FlutterFlowTheme.of(context)
                                                      .primary,
                                            ),
                                          ),
                                          Expanded(
                                            child: RichText(
                                              textScaler: MediaQuery.of(context)
                                                  .textScaler,
                                              text: TextSpan(
                                                children: [
                                                  TextSpan(
                                                    text: FFLocalizations.of(
                                                            context)
                                                        .getText(
                                                      'o27apzw0' /* I confirm that the information... */,
                                                    ),
                                                    style: TextStyle(),
                                                  )
                                                ],
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.5,
                                                          lineHeight: 1.6,
                                                        ),
                                              ),
                                              textAlign: TextAlign.start,
                                            ),
                                          ),
                                        ]
                                            .divide(SizedBox(width: 12.0))
                                            .addToStart(SizedBox(width: 20.0))
                                            .addToEnd(SizedBox(width: 20.0)),
                                      ).animateOnPageLoad(animationsMap[
                                          'rowOnPageLoadAnimation']!),
                                    ].divide(SizedBox(height: 16.0)),
                                  ),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Expanded(
                                    child: FFButtonWidget(
                                      onPressed: () async {
                                        _model.draftSaved = true;
                                        safeSetState(() {});
                                        FFAppState().addToPendingPush(
                                            functions.buildRegisterFarmerJson(
                                                random_data.randomString(
                                                  10,
                                                  20,
                                                  true,
                                                  false,
                                                  true,
                                                ),
                                                _model
                                                    .newFarmerFirstNameTextController
                                                    .text,
                                                _model
                                                    .newFarmerMiddleNameTextController
                                                    .text,
                                                _model
                                                    .newFarmerSurnameTextController
                                                    .text,
                                                _model.radioGroupValue!,
                                                functions.formatDateToDDMMYYYY(
                                                    _model.dateOfBirth)!,
                                                _model.newFarmerAgeGroupValue!,
                                                _model.newFarmerTypeValue!,
                                                _model
                                                    .newFarmerNumberTextController
                                                    .text,
                                                _model
                                                    .newFarmerNrcTextController
                                                    .text,
                                                _model
                                                    .newFarmerPhoneTextController
                                                    .text,
                                                _model.consent.toString(),
                                                _model.farms.toList(),
                                                _model
                                                    .newFarmerVillageTextController
                                                    .text,
                                                _model
                                                    .newFarmerHouseholdHeadTextController
                                                    .text,
                                                10910,
                                                'Nangoma',
                                                26,
                                                'Draft',
                                                currentUserUid));
                                        FFAppState().farmerRegistrationDraft =
                                            functions.buildRegisterFarmerJson(
                                                random_data.randomString(
                                                  10,
                                                  20,
                                                  true,
                                                  false,
                                                  true,
                                                ),
                                                _model
                                                    .newFarmerFirstNameTextController
                                                    .text,
                                                _model
                                                    .newFarmerMiddleNameTextController
                                                    .text,
                                                _model
                                                    .newFarmerSurnameTextController
                                                    .text,
                                                _model.radioGroupValue!,
                                                functions.formatDateToDDMMYYYY(
                                                    _model.dateOfBirth)!,
                                                _model.newFarmerAgeGroupValue!,
                                                _model.newFarmerTypeValue!,
                                                _model
                                                    .newFarmerNumberTextController
                                                    .text,
                                                _model
                                                    .newFarmerNrcTextController
                                                    .text,
                                                _model
                                                    .newFarmerPhoneTextController
                                                    .text,
                                                _model.consent.toString(),
                                                _model.farms.toList(),
                                                _model
                                                    .newFarmerVillageTextController
                                                    .text,
                                                _model
                                                    .newFarmerHouseholdHeadTextController
                                                    .text,
                                                10910,
                                                'Nangoma',
                                                26,
                                                'Draft',
                                                currentUserUid);
                                        safeSetState(() {});

                                        context.goNamed(
                                          HomeWidget.routeName,
                                          extra: <String, dynamic>{
                                            '__transition_info__':
                                                TransitionInfo(
                                              hasTransition: true,
                                              transitionType:
                                                  PageTransitionType.fade,
                                              duration:
                                                  Duration(milliseconds: 0),
                                            ),
                                          },
                                        );

                                        if (FFAppState().isConnected) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Farmer saved locally and queued to sync.',
                                                style: TextStyle(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .white,
                                                  fontSize: 15.0,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 3000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              content: Text(
                                                'Farmer saved on this device. Sync when back online.',
                                                style: TextStyle(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .white,
                                                  fontSize: 15.0,
                                                ),
                                              ),
                                              duration:
                                                  Duration(milliseconds: 3000),
                                              backgroundColor:
                                                  FlutterFlowTheme.of(context)
                                                      .secondary,
                                            ),
                                          );
                                        }
                                      },
                                      text: FFLocalizations.of(context).getText(
                                        'kv1qu9j1' /* Save Farmer */,
                                      ),
                                      options: FFButtonOptions(
                                        height: 52.0,
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                        iconPadding:
                                            EdgeInsetsDirectional.fromSTEB(
                                                0.0, 0.0, 0.0, 0.0),
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              fontSize: 16.0,
                                              letterSpacing: 0.6,
                                            ),
                                        elevation: 3.0,
                                        borderRadius:
                                            BorderRadius.circular(12.0),
                                        hoverColor: FlutterFlowTheme.of(context)
                                            .secondary,
                                        hoverTextColor:
                                            FlutterFlowTheme.of(context).white,
                                        hoverElevation: 4.0,
                                      ),
                                    ),
                                  ),
                                ].divide(SizedBox(width: 10.0)),
                              ),
                            ]
                                .divide(SizedBox(height: 6.0))
                                .addToEnd(SizedBox(height: 12.0)),
                          ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

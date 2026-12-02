import '/backend/api_requests/api_calls.dart';
import '/components/farm_details_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'farmer_profile_widget_route.dart' as _route;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'farmer_profile_model.dart';
export 'farmer_profile_model.dart';

/// profile
class FarmerProfileWidget extends StatefulWidget {
  const FarmerProfileWidget({
    super.key,
    required this.farmerInformation,
  });

  final dynamic farmerInformation;

  static String get routeName => _route.FarmerProfileWidgetRoute.routeName;
  static set routeName(String value) =>
      _route.FarmerProfileWidgetRoute.routeName = value;
  static String get routePath => _route.FarmerProfileWidgetRoute.routePath;
  static set routePath(String value) =>
      _route.FarmerProfileWidgetRoute.routePath = value;

  @override
  State<FarmerProfileWidget> createState() => _FarmerProfileWidgetState();
}

class _FarmerProfileWidgetState extends State<FarmerProfileWidget>
    with TickerProviderStateMixin {
  late FarmerProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FarmerProfileModel());

    _model.newFarmerFirstNameTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.first_name''',
    ).toString());
    _model.newFarmerFirstNameFocusNode ??= FocusNode();

    _model.newFarmerMiddleNameTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.middle_name''',
    ).toString());
    _model.newFarmerMiddleNameFocusNode ??= FocusNode();

    _model.newFarmerSurnameTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.surname''',
    ).toString());
    _model.newFarmerSurnameFocusNode ??= FocusNode();

    _model.newFarmerNrcTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.nrc''',
    ).toString());
    _model.newFarmerNrcFocusNode ??= FocusNode();

    _model.newFarmerNrcMask = MaskTextInputFormatter(
        mask: '######/##/#',
        initialText: _model.newFarmerNrcTextController?.text);
    _model.newFarmerPhoneTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.phone''',
    ).toString());
    _model.newFarmerPhoneFocusNode ??= FocusNode();

    _model.newFarmerPhoneMask = MaskTextInputFormatter(
        mask: '0#########',
        initialText: _model.newFarmerPhoneTextController?.text);
    _model.newFarmerHouseholdHeadTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.household_head_name''',
    ).toString());
    _model.newFarmerHouseholdHeadFocusNode ??= FocusNode();

    _model.newFarmerEmailTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.email''',
    ).toString());
    _model.newFarmerEmailFocusNode ??= FocusNode();

    _model.genderTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.gender''',
    ).toString());
    _model.genderFocusNode ??= FocusNode();

    _model.typeTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.farmer_type''',
    ).toString());
    _model.typeFocusNode ??= FocusNode();

    _model.newFarmerVillageTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.village''',
    ).toString());
    _model.newFarmerVillageFocusNode ??= FocusNode();

    _model.newFarmerGroupTextController ??= TextEditingController(
        text: getJsonField(
      widget.farmerInformation,
      r'''$.farmer_group''',
    ).toString());
    _model.newFarmerGroupFocusNode ??= FocusNode();

    animationsMap.addAll({
      'iconButtonOnActionTriggerAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: 0.0,
            end: 2.5,
          ),
        ],
      ),
      'iconButtonOnActionTriggerAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onActionTrigger,
        applyInitialState: true,
        effectsBuilder: () => [
          RotateEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1500.0.ms,
            begin: 0.0,
            end: 2.5,
          ),
        ],
      ),
    });
    setupAnimations(
      animationsMap.values.where((anim) =>
          anim.trigger == AnimationTrigger.onActionTrigger ||
          !anim.applyInitialState),
      this,
    );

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
            leading: Visibility(
              visible: FFAppState().isConnected &&
                  ((_model.firstName != null && _model.firstName != '') ||
                      (_model.middleName != null && _model.middleName != '') ||
                      (_model.surname != null && _model.surname != '') ||
                      (_model.nrc != null && _model.nrc != '') ||
                      (_model.phone != null && _model.phone != '') ||
                      (_model.houseHoldName != null &&
                          _model.houseHoldName != '') ||
                      (_model.email != null && _model.email != '') ||
                      (_model.gender != null && _model.gender != '') ||
                      (_model.farmerType != null && _model.farmerType != '') ||
                      (_model.village != null && _model.village != '') ||
                      (_model.farmerGroup != null && _model.farmerGroup != '')),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: (FFMainAxisAlignment.center).flutterValue,
                children: [
                  if (FFAppState().isConnected &&
                      ((_model.firstName != null && _model.firstName != '') ||
                          (_model.middleName != null &&
                              _model.middleName != '') ||
                          (_model.surname != null && _model.surname != '') ||
                          (_model.nrc != null && _model.nrc != '') ||
                          (_model.phone != null && _model.phone != '') ||
                          (_model.houseHoldName != null &&
                              _model.houseHoldName != '') ||
                          (_model.email != null && _model.email != '') ||
                          (_model.gender != null && _model.gender != '') ||
                          (_model.farmerType != null &&
                              _model.farmerType != '') ||
                          (_model.village != null && _model.village != '') ||
                          (_model.farmerGroup != null &&
                              _model.farmerGroup != '')))
                    Expanded(
                      child: FlutterFlowIconButton(
                        borderRadius: 8.0,
                        buttonSize: 40.0,
                        hoverIconColor: FlutterFlowTheme.of(context).primary,
                        icon: Icon(
                          Icons.save,
                          color: FlutterFlowTheme.of(context).white,
                          size: 22.0,
                        ),
                        onPressed: () async {
                          _model.editFarmer =
                              await FarmersGroup.editFarmerCall.call(
                            uuid: getJsonField(
                              widget.farmerInformation,
                              r'''$.uuid''',
                            ).toString(),
                            firstName:
                                _model.newFarmerFirstNameTextController.text,
                            middleName:
                                _model.newFarmerMiddleNameTextController.text,
                            surname: _model.newFarmerSurnameTextController.text,
                            gender: _model.genderTextController.text,
                            farmerType: _model.typeTextController.text,
                            nrc: _model.newFarmerNrcTextController.text,
                            phone: _model.newFarmerPhoneTextController.text,
                            email: _model.newFarmerEmailTextController.text,
                            village: _model.newFarmerVillageTextController.text,
                            householdHeadName: _model
                                .newFarmerHouseholdHeadTextController.text,
                            farmerGroup:
                                _model.newFarmerGroupTextController.text,
                          );

                          if ((_model.editFarmer?.succeeded ?? true)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Farmer details saved locally and queued to sync.',
                                  style: TextStyle(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context).white,
                                    fontSize: 15.0,
                                  ),
                                ),
                                duration: Duration(milliseconds: 3000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).secondary,
                              ),
                            );
                            context.safePop();
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Something went wrong, please try again later.',
                                  style: TextStyle(
                                    fontFamily: 'Helvetica Display Now',
                                    color: FlutterFlowTheme.of(context).white,
                                    fontSize: 15.0,
                                  ),
                                ),
                                duration: Duration(milliseconds: 3000),
                                backgroundColor:
                                    FlutterFlowTheme.of(context).red1,
                              ),
                            );
                            context.safePop();
                          }

                          safeSetState(() {});
                        },
                      ),
                    ),
                  if (!((_model.firstName != null && _model.firstName != '') ||
                      (_model.middleName != null && _model.middleName != '') ||
                      (_model.surname != null && _model.surname != '') ||
                      (_model.nrc != null && _model.nrc != '') ||
                      (_model.phone != null && _model.phone != '') ||
                      (_model.houseHoldName != null &&
                          _model.houseHoldName != '') ||
                      (_model.email != null && _model.email != '') ||
                      (_model.gender != null && _model.gender != '') ||
                      (_model.farmerType != null && _model.farmerType != '') ||
                      (_model.village != null && _model.village != '') ||
                      (_model.farmerGroup != null && _model.farmerGroup != '')))
                    Expanded(
                      child: FlutterFlowIconButton(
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
                    ),
                ],
              ),
            ),
            title: Text(
              FFLocalizations.of(context).getText(
                'f69s8erf' /* Farmer Record */,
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
          child: Container(
            width: MediaQuery.sizeOf(context).width,
            child: Stack(
              children: [
                Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment:
                          (FFMainAxisAlignment.start).flutterValue,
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
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 24.0),
                        child: ListView(
                          padding: EdgeInsets.fromLTRB(
                            0,
                            20.0,
                            0,
                            40.0,
                          ),
                          primary: false,
                          shrinkWrap: true,
                          children: [
                            if (widget.farmerInformation != null)
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.start).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 16.0),
                                    child: Column(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 6.0),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.max,
                                            children: [
                                              Text(
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  'nvobsgw6' /* Personal Information */,
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          letterSpacing: 0.4,
                                                          fontWeight:
                                                              FontWeight.bold,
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
                                                FFLocalizations.of(context)
                                                    .getText(
                                                  '4u2t5owm' /* The farmer’s personal and iden... */,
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
                                      ].divide(SizedBox(height: 4.0)),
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
                                            controller: _model
                                                .newFarmerFirstNameTextController,
                                            focusNode: _model
                                                .newFarmerFirstNameFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerFirstNameTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.firstName = _model
                                                    .newFarmerFirstNameTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.words,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'onp4tj8u' /* First Name */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'awtqnxvn' /* First name */,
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
                                              contentPadding:
                                                  EdgeInsets.all(14.0),
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.5,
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
                                                    selection:
                                                        newValue.selection,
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
                                            focusNode: _model
                                                .newFarmerMiddleNameFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerMiddleNameTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.middleName = _model
                                                    .newFarmerMiddleNameTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.words,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'dgz28l2j' /* Middle Name */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'acd7o5pd' /* Optional */,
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
                                              contentPadding:
                                                  EdgeInsets.all(14.0),
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.5,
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
                                                    selection:
                                                        newValue.selection,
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
                                            focusNode: _model
                                                .newFarmerSurnameFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerSurnameTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.surname = _model
                                                    .newFarmerSurnameTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.words,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'r6sknpcx' /* Surname */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'a651ld8h' /* Surname */,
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
                                              contentPadding:
                                                  EdgeInsets.all(14.0),
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.5,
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
                                                    selection:
                                                        newValue.selection,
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
                                                .newFarmerNrcTextController,
                                            focusNode:
                                                _model.newFarmerNrcFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerNrcTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.nrc = _model
                                                    .newFarmerNrcTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.none,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'mb55ra72' /* NRC Number */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'ryf2xkgd' /* e.g 123456/78/1 */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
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
                                              contentPadding:
                                                  EdgeInsets.all(14.0),
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.5,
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
                                            controller: _model
                                                .newFarmerPhoneTextController,
                                            focusNode:
                                                _model.newFarmerPhoneFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerPhoneTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.phone = _model
                                                    .newFarmerPhoneTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'hrgi10y9' /* Phone Number */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'y8siyvy8' /* e.g +260971234567 */,
                                              ),
                                              hintStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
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
                                              contentPadding:
                                                  EdgeInsets.all(14.0),
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 15.5,
                                                  letterSpacing: 0.4,
                                                ),
                                            maxLines: null,
                                            keyboardType: (FFKeyboardType.phone)
                                                .flutterValue,
                                            validator: _model
                                                .newFarmerPhoneTextControllerValidator
                                                .asValidator(context),
                                            inputFormatters: [
                                              _model.newFarmerPhoneMask
                                            ],
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmerHouseholdHeadTextController,
                                            focusNode: _model
                                                .newFarmerHouseholdHeadFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerHouseholdHeadTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.houseHoldName = _model
                                                    .newFarmerHouseholdHeadTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.sentences,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'qwpg2zc9' /* Household Head Name */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'direyqe0' /* Full name */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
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
                                                .newFarmerEmailTextController,
                                            focusNode:
                                                _model.newFarmerEmailFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerEmailTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.email = _model
                                                    .newFarmerEmailTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '63nzy0ls' /* Email */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '4ashjt2t' /* name@example.com */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
                                            ),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.emailAddress)
                                                    .flutterValue,
                                            validator: _model
                                                .newFarmerEmailTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller:
                                                _model.genderTextController,
                                            focusNode: _model.genderFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.genderTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.gender = _model
                                                    .genderTextController.text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'ih9hy5zb' /* Gender */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'vb55y33h' /* name@example.com */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
                                            ),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.emailAddress)
                                                    .flutterValue,
                                            validator: _model
                                                .genderTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller:
                                                _model.typeTextController,
                                            focusNode: _model.typeFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.typeTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.farmerType = _model
                                                    .typeTextController.text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                '6bn6tdhd' /* Farmer Type */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'hp59yhfd' /* name@example.com */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
                                            ),
                                            maxLines: null,
                                            keyboardType:
                                                (FFKeyboardType.emailAddress)
                                                    .flutterValue,
                                            validator: _model
                                                .typeTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmerVillageTextController,
                                            focusNode: _model
                                                .newFarmerVillageFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerVillageTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.village = _model
                                                    .newFarmerVillageTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'c0w76sof' /* Village */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'z5ps5uso' /* Village name */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
                                            ),
                                            maxLines: null,
                                            validator: _model
                                                .newFarmerVillageTextControllerValidator
                                                .asValidator(context),
                                          ),
                                          TextFormField(
                                            controller: _model
                                                .newFarmerGroupTextController,
                                            focusNode:
                                                _model.newFarmerGroupFocusNode,
                                            onChanged: (_) =>
                                                EasyDebounce.debounce(
                                              '_model.newFarmerGroupTextController',
                                              Duration(milliseconds: 2000),
                                              () async {
                                                _model.farmerGroup = _model
                                                    .newFarmerGroupTextController
                                                    .text;
                                                safeSetState(() {});
                                              },
                                            ),
                                            textCapitalization:
                                                TextCapitalization.sentences,
                                            obscureText: false,
                                            decoration: InputDecoration(
                                              labelText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'je574qrr' /* Farmer Group/Cooperative */,
                                              ),
                                              labelStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .override(
                                                        fontFamily:
                                                            'Helvetica Display Now',
                                                        fontSize: 15.5,
                                                        letterSpacing: 0.4,
                                                      ),
                                              hintText:
                                                  FFLocalizations.of(context)
                                                      .getText(
                                                'bk0via76' /* Group name */,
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
                                            ),
                                            style: TextStyle(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              fontWeight: FontWeight.normal,
                                              fontSize: 15.5,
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
                                        ].divide(SizedBox(height: 16.0)),
                                      ),
                                    ),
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
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(6.0, 0.0, 20.0, 40.0),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 4.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Stack(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                children: [
                                  Material(
                                    color: Colors.transparent,
                                    elevation: 1.5,
                                    shape: const CircleBorder(),
                                    child: Container(
                                      width: 63.0,
                                      height: 63.0,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                            FlutterFlowTheme.of(context)
                                                .secondary
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(1.0, 0.87),
                                          end:
                                              AlignmentDirectional(-1.0, -0.87),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 60.0,
                                    height: 60.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context).primary,
                                          FlutterFlowTheme.of(context).secondary
                                        ],
                                        stops: [0.0, 1.0],
                                        begin: AlignmentDirectional(0.0, -1.0),
                                        end: AlignmentDirectional(0, 1.0),
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: FlutterFlowIconButton(
                                          borderColor: Colors.transparent,
                                          borderRadius: 80.0,
                                          buttonSize: 60.0,
                                          hoverColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                          hoverIconColor:
                                              FlutterFlowTheme.of(context)
                                                  .white,
                                          icon: Icon(
                                            Icons.call,
                                            color: FlutterFlowTheme.of(context)
                                                .white,
                                            size: 22.0,
                                          ),
                                          onPressed: () async {
                                            if (getJsonField(
                                                  widget.farmerInformation,
                                                  r'''$.phone''',
                                                ) !=
                                                null) {
                                              await launchUrl(Uri(
                                                scheme: 'tel',
                                                path: getJsonField(
                                                  widget.farmerInformation,
                                                  r'''$.phone''',
                                                ).toString(),
                                              ));
                                            } else {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                  content: Text(
                                                    'No phone number detected.',
                                                    style: TextStyle(
                                                      fontFamily:
                                                          'Helvetica Display Now',
                                                      color: Color(0x00000000),
                                                      fontSize: 15.0,
                                                    ),
                                                  ),
                                                  duration: Duration(
                                                      milliseconds: 4000),
                                                ),
                                              );
                                            }
                                          },
                                        ).animateOnActionTrigger(
                                          animationsMap[
                                              'iconButtonOnActionTriggerAnimation1']!,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Stack(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                children: [
                                  Material(
                                    color: Colors.transparent,
                                    elevation: 1.5,
                                    shape: const CircleBorder(),
                                    child: Container(
                                      width: 63.0,
                                      height: 63.0,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            FlutterFlowTheme.of(context)
                                                .primary,
                                            FlutterFlowTheme.of(context)
                                                .secondary
                                          ],
                                          stops: [0.0, 1.0],
                                          begin:
                                              AlignmentDirectional(1.0, 0.87),
                                          end:
                                              AlignmentDirectional(-1.0, -0.87),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                  Container(
                                    width: 60.0,
                                    height: 60.0,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          FlutterFlowTheme.of(context).primary,
                                          FlutterFlowTheme.of(context).secondary
                                        ],
                                        stops: [0.0, 1.0],
                                        begin: AlignmentDirectional(0.0, -1.0),
                                        end: AlignmentDirectional(0, 1.0),
                                      ),
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                      ),
                                    ),
                                  ),
                                  Column(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Builder(
                                        builder: (context) =>
                                            FlutterFlowIconButton(
                                          borderColor: Colors.transparent,
                                          borderRadius: 80.0,
                                          buttonSize: 60.0,
                                          hoverColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                          hoverIconColor:
                                              FlutterFlowTheme.of(context)
                                                  .white,
                                          icon: Icon(
                                            Icons.agriculture_sharp,
                                            color: FlutterFlowTheme.of(context)
                                                .white,
                                            size: 24.0,
                                          ),
                                          onPressed: () async {
                                            await showDialog(
                                              context: context,
                                              builder: (dialogContext) {
                                                return Dialog(
                                                  elevation: 0,
                                                  insetPadding: EdgeInsets.zero,
                                                  backgroundColor:
                                                      Colors.transparent,
                                                  alignment:
                                                      AlignmentDirectional(
                                                              0.0, 0.0)
                                                          .resolve(
                                                              Directionality.of(
                                                                  context)),
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      FocusScope.of(
                                                              dialogContext)
                                                          .unfocus();
                                                      FocusManager
                                                          .instance.primaryFocus
                                                          ?.unfocus();
                                                    },
                                                    child: FarmDetailsWidget(
                                                      farms: getJsonField(
                                                        widget
                                                            .farmerInformation,
                                                        r'''$.farms[:]''',
                                                        true,
                                                      )!,
                                                    ),
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                        ).animateOnActionTrigger(
                                          animationsMap[
                                              'iconButtonOnActionTriggerAnimation2']!,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ].divide(SizedBox(height: 16.0)),
                          ),
                        ),
                      ].divide(SizedBox(width: 8.0)),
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

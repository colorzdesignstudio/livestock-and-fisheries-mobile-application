import '/auth/custom_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:just_audio/just_audio.dart';
import 'package:provider/provider.dart';
import 'verification_page_model.dart';
export 'verification_page_model.dart';

class VerificationPageWidget extends StatefulWidget {
  const VerificationPageWidget({
    super.key,
    this.phone,
    required this.challengeID,
  });

  final String? phone;
  final String? challengeID;

  static String routeName = 'verificationPage';
  static String routePath = '/verification';

  @override
  State<VerificationPageWidget> createState() => _VerificationPageWidgetState();
}

class _VerificationPageWidgetState extends State<VerificationPageWidget>
    with TickerProviderStateMixin {
  late VerificationPageModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => VerificationPageModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      _model.startTimer = true;
      safeSetState(() {});
      _model.getCoordinates = await GetCoordinatesReverseCall.call(
        latitude:
            functions.getLatitudeAsDouble(currentUserLocationValue!).toString(),
        longitude: functions
            .getLongitudeAsDouble(currentUserLocationValue!)
            .toString(),
      );

      if ((_model.getCoordinates?.succeeded ?? true)) {
        FFAppState().latitude = GetCoordinatesReverseCall.latitude(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!;
        FFAppState().longitude = GetCoordinatesReverseCall.longitude(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!;
        FFAppState().deviceLocation = GetCoordinatesReverseCall.district(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!;
        FFAppState().myProvince = GetCoordinatesReverseCall.province(
          (_model.getCoordinates?.jsonBody ?? ''),
        )!;
        safeSetState(() {});
        await Future.delayed(
          Duration(
            milliseconds: 60000,
          ),
        );
      } else {
        await Future.delayed(
          Duration(
            milliseconds: 60000,
          ),
        );
      }

      _model.startTimer = false;
      safeSetState(() {});
    });

    _model.pinCodeFocusNode ??= FocusNode();

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ScaleEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: Offset(0.5, 0.5),
            end: Offset(1.0, 1.0),
          ),
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      'iconOnPageLoadAnimation1': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 1000.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 1000.0.ms,
            begin: Offset(15.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      'iconOnPageLoadAnimation2': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 200.0.ms,
            duration: 600.0.ms,
            begin: Offset(15.0, 0.0),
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
        body: SafeArea(
          top: true,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              children: [
                Container(
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          controller: _model.columnController,
                          child: Column(
                            mainAxisSize: MainAxisSize.max,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Container(
                                    width: 100.0,
                                    height: 100.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).online,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Container(
                                        width: 80.0,
                                        height: 80.0,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Align(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          child: FaIcon(
                                            FaIconData(const IconData(
                                                /* solidEnvelopeOpen */ 0xf2b6,
                                                fontFamily: 'FontAwesomeSolid',
                                                fontPackage:
                                                    'font_awesome_flutter')),
                                            color: FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                            size: 30.0,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ).animateOnPageLoad(animationsMap[
                                      'containerOnPageLoadAnimation']!),
                                ].addToStart(SizedBox(height: 30.0)),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    24.0, 16.0, 24.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.max,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Flexible(
                                          child: Text(
                                            FFLocalizations.of(context).getText(
                                              'tzhi726y' /* Verification Code */,
                                            ),
                                            style: FlutterFlowTheme.of(context)
                                                .titleLarge
                                                .override(
                                                  fontFamily:
                                                      'Helvetica Display Now',
                                                  fontSize: 21.0,
                                                  letterSpacing: 0.4,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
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
                                                    'dxnvm6wi' /* We have to sent a verification... */,
                                                  ),
                                                  style: TextStyle(),
                                                ),
                                                TextSpan(
                                                  text: valueOrDefault<String>(
                                                    widget.phone,
                                                    'your registered phone number',
                                                  ),
                                                  style: TextStyle(
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                  ),
                                                ),
                                                TextSpan(
                                                  text: FFLocalizations.of(
                                                          context)
                                                      .getText(
                                                    '219onn6i' /* .  Please enter the code to pr... */,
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
                                                        fontSize: 17.0,
                                                        letterSpacing: 0.4,
                                                        fontWeight:
                                                            FontWeight.normal,
                                                        lineHeight: 1.5,
                                                      ),
                                            ),
                                            textAlign: TextAlign.center,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ].divide(SizedBox(height: 10.0)),
                                ),
                              ),
                              if (_model.startTimer)
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      (FFMainAxisAlignment.center).flutterValue,
                                  children: [
                                    Container(
                                      width: 80.0,
                                      height: 80.0,
                                      child:
                                          custom_widgets.VerificationCountdown(
                                        width: 80.0,
                                        height: 80.0,
                                        startTimer: _model.startTimer,
                                        onComplete: () async {},
                                      ),
                                    ),
                                  ],
                                ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 20.0, 0.0),
                                child: PinCodeTextField(
                                  autoDisposeControllers: false,
                                  appContext: context,
                                  length: 6,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .override(
                                        fontFamily: 'Helvetica Display Now',
                                        fontSize: 20.0,
                                        letterSpacing: 0.0,
                                      ),
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  enableActiveFill: false,
                                  autoFocus: true,
                                  focusNode: _model.pinCodeFocusNode,
                                  enablePinAutofill: true,
                                  errorTextSpace: 16.0,
                                  showCursor: true,
                                  cursorColor:
                                      FlutterFlowTheme.of(context).primary,
                                  obscureText: false,
                                  keyboardType: TextInputType.number,
                                  inputFormatters: [
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  animationCurve: Curves.easeInOut,
                                  animationDuration:
                                      Duration(milliseconds: 300),
                                  pinTheme: PinTheme(
                                    fieldHeight: 55.0,
                                    fieldWidth: 50.0,
                                    borderWidth: 1.0,
                                    borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(10.0),
                                      bottomRight: Radius.circular(10.0),
                                      topLeft: Radius.circular(10.0),
                                      topRight: Radius.circular(10.0),
                                    ),
                                    shape: PinCodeFieldShape.box,
                                    activeColor:
                                        FlutterFlowTheme.of(context).primary,
                                    inactiveColor:
                                        FlutterFlowTheme.of(context).grey2,
                                    selectedColor:
                                        FlutterFlowTheme.of(context).grey,
                                    errorBorderColor: Color(0xFFE42727),
                                    errorBorderWidth: 1.0,
                                  ),
                                  controller: _model.pinCodeController,
                                  onChanged: (_) {},
                                  autovalidateMode:
                                      AutovalidateMode.onUserInteraction,
                                  validator: _model.pinCodeControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        height: 52.0,
                                        child: Stack(
                                          alignment:
                                              AlignmentDirectional(0.0, 0.0),
                                          children: [
                                            AnimatedOpacity(
                                              opacity: valueOrDefault<double>(
                                                _model.success || _model.red
                                                    ? 1.0
                                                    : 0.0,
                                                0.0,
                                              ),
                                              duration: 600.0.ms,
                                              curve: Curves.easeInOut,
                                              child: Material(
                                                color: Colors.transparent,
                                                elevation: 3.0,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          8.0),
                                                ),
                                                child: Container(
                                                  width: double.infinity,
                                                  height: 52.0,
                                                  decoration: BoxDecoration(
                                                    color: _model.red
                                                        ? FlutterFlowTheme.of(
                                                                context)
                                                            .error
                                                        : FlutterFlowTheme.of(
                                                                context)
                                                            .secondary,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    border: Border.all(
                                                      color: Colors.transparent,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            AnimatedOpacity(
                                              opacity: valueOrDefault<double>(
                                                !(_model.success || _model.red)
                                                    ? 1.0
                                                    : 0.0,
                                                0.0,
                                              ),
                                              duration: 300.0.ms,
                                              curve: Curves.easeInOut,
                                              child: Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: FFButtonWidget(
                                                  onPressed: (_model.success ||
                                                          _model.red)
                                                      ? null
                                                      : () async {
                                                          _model.clicked = true;
                                                          safeSetState(() {});
                                                          _model.verifyAPI =
                                                              await AuthenticationGroup
                                                                  .verifyOTPCall
                                                                  .call(
                                                            challengeID: widget
                                                                .challengeID,
                                                            code: _model
                                                                .pinCodeController!
                                                                .text,
                                                          );

                                                          if ((_model.verifyAPI
                                                                  ?.succeeded ??
                                                              true)) {
                                                            _model.startTimer =
                                                                false;
                                                            safeSetState(() {});
                                                            FFAppState()
                                                                    .authToken =
                                                                AuthenticationGroup
                                                                    .verifyOTPCall
                                                                    .access(
                                                              (_model.verifyAPI
                                                                      ?.jsonBody ??
                                                                  ''),
                                                            )!;
                                                            safeSetState(() {});
                                                            _model.apiCSRF =
                                                                await AuthenticationGroup
                                                                    .cSRFTokenCall
                                                                    .call(
                                                              jwt: FFAppState()
                                                                  .authToken,
                                                            );

                                                            if ((_model.apiCSRF
                                                                    ?.succeeded ??
                                                                true)) {
                                                              _model.success =
                                                                  true;
                                                              _model.show =
                                                                  false;
                                                              safeSetState(
                                                                  () {});
                                                              GoRouter.of(
                                                                      context)
                                                                  .prepareAuthEvent();
                                                              await authManager
                                                                  .signIn(
                                                                authenticationToken:
                                                                    AuthenticationGroup
                                                                        .verifyOTPCall
                                                                        .access(
                                                                  (_model.verifyAPI
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ),
                                                                refreshToken:
                                                                    AuthenticationGroup
                                                                        .verifyOTPCall
                                                                        .refresh(
                                                                  (_model.verifyAPI
                                                                          ?.jsonBody ??
                                                                      ''),
                                                                ),
                                                                authUid: AuthenticationGroup
                                                                    .verifyOTPCall
                                                                    .userID(
                                                                      (_model.verifyAPI
                                                                              ?.jsonBody ??
                                                                          ''),
                                                                    )
                                                                    ?.toString(),
                                                                userData:
                                                                    UserInformationStruct(
                                                                  id: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .userID(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  username: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .username(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  firstName: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .firstName(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  lastName: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .lastName(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  fullName: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .fullName(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                  email: AuthenticationGroup
                                                                      .verifyOTPCall
                                                                      .email(
                                                                    (_model.verifyAPI
                                                                            ?.jsonBody ??
                                                                        ''),
                                                                  ),
                                                                ),
                                                              );
                                                              if (FFAppState()
                                                                  .sound) {
                                                                _model.soundPlayer ??=
                                                                    AudioPlayer();
                                                                if (_model
                                                                    .soundPlayer!
                                                                    .playing) {
                                                                  await _model
                                                                      .soundPlayer!
                                                                      .stop();
                                                                }
                                                                _model
                                                                    .soundPlayer!
                                                                    .setVolume(
                                                                        0.05);
                                                                await _model
                                                                    .soundPlayer!
                                                                    .setAsset(
                                                                        'assets/audios/success_sound.wav')
                                                                    .then((_) => _model
                                                                        .soundPlayer!
                                                                        .play());
                                                              } else {
                                                                await Future
                                                                    .delayed(
                                                                  Duration(
                                                                    milliseconds:
                                                                        500,
                                                                  ),
                                                                );
                                                              }

                                                              _model.apiFarmers =
                                                                  await FarmersGroup
                                                                      .getFarmersCall
                                                                      .call(
                                                                csrfToken:
                                                                    FFAppState()
                                                                        .csrfToken,
                                                                jwt:
                                                                    currentAuthenticationToken,
                                                              );

                                                              if ((_model
                                                                      .apiFarmers
                                                                      ?.succeeded ??
                                                                  true)) {
                                                                FFAppState()
                                                                        .farmers =
                                                                    FarmersGroup
                                                                        .getFarmersCall
                                                                        .resultsData(
                                                                          (_model.apiFarmers?.jsonBody ??
                                                                              ''),
                                                                        )!
                                                                        .toList()
                                                                        .cast<
                                                                            dynamic>();
                                                                safeSetState(
                                                                    () {});
                                                              }

                                                              context
                                                                  .goNamedAuth(
                                                                HomeWidget
                                                                    .routeName,
                                                                context.mounted,
                                                                extra: <String,
                                                                    dynamic>{
                                                                  '__transition_info__':
                                                                      TransitionInfo(
                                                                    hasTransition:
                                                                        true,
                                                                    transitionType:
                                                                        PageTransitionType
                                                                            .fade,
                                                                    duration: Duration(
                                                                        milliseconds:
                                                                            0),
                                                                  ),
                                                                },
                                                              );
                                                            }
                                                          } else {
                                                            _model.show = false;
                                                            _model.red = true;
                                                            safeSetState(() {});
                                                            await Future
                                                                .delayed(
                                                              Duration(
                                                                milliseconds:
                                                                    2000,
                                                              ),
                                                            );
                                                            _model.show = true;
                                                            _model.red = false;
                                                            _model.clicked =
                                                                false;
                                                            safeSetState(() {});
                                                          }

                                                          safeSetState(() {});
                                                        },
                                                  text: _model.show
                                                      ? 'Submit'
                                                      : '',
                                                  options: FFButtonOptions(
                                                    width: double.infinity,
                                                    height: 52.0,
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    iconPadding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(0.0, 0.0,
                                                                0.0, 0.0),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primary,
                                                    textStyle: FlutterFlowTheme
                                                            .of(context)
                                                        .titleMedium
                                                        .override(
                                                          fontFamily:
                                                              'Helvetica Display Now',
                                                          color: Colors.white,
                                                          fontSize: 15.0,
                                                          letterSpacing: 0.4,
                                                          fontWeight:
                                                              FontWeight.normal,
                                                        ),
                                                    elevation: 3.0,
                                                    borderSide: BorderSide(
                                                      color: Colors.transparent,
                                                      width: 0.0,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    disabledColor:
                                                        valueOrDefault<Color>(
                                                      () {
                                                        if (_model.success) {
                                                          return FlutterFlowTheme
                                                                  .of(context)
                                                              .secondary;
                                                        } else if (_model.red) {
                                                          return Colors
                                                              .transparent;
                                                        } else {
                                                          return FlutterFlowTheme
                                                                  .of(context)
                                                              .grey2;
                                                        }
                                                      }(),
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .grey2,
                                                    ),
                                                    disabledTextColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .white,
                                                    hoverColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .secondary,
                                                    hoverTextColor:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .white,
                                                    hoverElevation: 4.0,
                                                  ),
                                                  showLoadingIndicator:
                                                      _model.show,
                                                ),
                                              ),
                                            ),
                                            if (_model.success)
                                              Align(
                                                alignment: AlignmentDirectional(
                                                    0.0, 0.0),
                                                child: Icon(
                                                  Icons.check_circle,
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .white,
                                                  size: 14.5,
                                                ).animateOnPageLoad(animationsMap[
                                                    'iconOnPageLoadAnimation1']!),
                                              ),
                                            if (_model.red)
                                              Icon(
                                                Icons.cancel,
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .white,
                                                size: 14.5,
                                              ).animateOnPageLoad(animationsMap[
                                                  'iconOnPageLoadAnimation2']!),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ]
                                    .divide(SizedBox(width: 16.0))
                                    .addToStart(SizedBox(width: 24.0))
                                    .addToEnd(SizedBox(width: 24.0)),
                              ),
                              if (!_model.startTimer)
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 6.0, 0.0, 0.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        FFLocalizations.of(context).getText(
                                          'pm0tk10m' /* Didn't get the verification co... */,
                                        ),
                                        textAlign: TextAlign.start,
                                        style: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .override(
                                              fontFamily:
                                                  'Helvetica Display Now',
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .accent1,
                                              fontSize: 15.5,
                                              letterSpacing: 0.6,
                                              fontWeight: FontWeight.normal,
                                            ),
                                      ),
                                      FFButtonWidget(
                                        onPressed: () async {
                                          _model.apiResult1l9 =
                                              await AuthenticationGroup
                                                  .resendOTPCall
                                                  .call(
                                            challengeID: widget.challengeID,
                                          );

                                          if ((_model.apiResult1l9?.succeeded ??
                                              true)) {
                                            _model.startTimer = true;
                                            safeSetState(() {});
                                            await Future.delayed(
                                              Duration(
                                                milliseconds: 60000,
                                              ),
                                            );
                                            _model.startTimer = false;
                                            safeSetState(() {});
                                          }

                                          safeSetState(() {});
                                        },
                                        text:
                                            FFLocalizations.of(context).getText(
                                          'bwtldt1l' /* Resend */,
                                        ),
                                        options: FFButtonOptions(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: Color(0x0009AC71),
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .titleSmall
                                              .override(
                                                fontFamily:
                                                    'Helvetica Display Now',
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                fontSize: 15.5,
                                                letterSpacing: 0.4,
                                                fontWeight: FontWeight.w500,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(8.0),
                                          hoverColor: Color(0x0009AC71),
                                          hoverTextColor:
                                              FlutterFlowTheme.of(context)
                                                  .secondary,
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 2.0)),
                                  ),
                                ),
                            ].divide(SizedBox(height: 16.0)),
                          ),
                        ),
                      ),
                    ],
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

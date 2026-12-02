import '/components/nav_bar_widget.dart';
import '/components/settings_row_widget.dart';
import '/components/switch_row_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'settings_widget.dart' show SettingsWidget;
import 'package:flutter/material.dart';

class SettingsModel extends FlutterFlowModel<SettingsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Column widget.
  ScrollController? columnController;
  // Model for SettingsRow component.
  late SettingsRowModel settingsRowModel1;
  // Model for SettingsRow component.
  late SettingsRowModel settingsRowModel2;
  // Model for SwitchRow component.
  late SwitchRowModel switchRowModel1;
  // Model for SwitchRow component.
  late SwitchRowModel switchRowModel2;
  // Model for navBar component.
  late NavBarModel navBarModel;

  @override
  void initState(BuildContext context) {
    columnController = ScrollController();
    settingsRowModel1 = createModel(context, () => SettingsRowModel());
    settingsRowModel2 = createModel(context, () => SettingsRowModel());
    switchRowModel1 = createModel(context, () => SwitchRowModel());
    switchRowModel2 = createModel(context, () => SwitchRowModel());
    navBarModel = createModel(context, () => NavBarModel());
  }

  @override
  void dispose() {
    columnController?.dispose();
    settingsRowModel1.dispose();
    settingsRowModel2.dispose();
    switchRowModel1.dispose();
    switchRowModel2.dispose();
    navBarModel.dispose();
  }
}

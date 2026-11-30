// `localizationsDelegates` for every MaterialApp: easy_localization's
// translations plus the Material, Cupertino and Widgets localizations (ar, en).
//
// Source: new (Flutter 3.47+ moved Material/Cupertino out of the SDK into
//         material_ui/cupertino_ui. easy_localization's
//         `context.localizationDelegates` still lists the legacy
//         flutter_localizations delegates, which material_ui widgets don't
//         find: "A MaterialLocalizations delegate that supports the ar locale
//         was not found").
// See docs/CONVENTIONS.md#localization.
import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';

extension AppLocalizationDelegates on BuildContext {
  /// Use this, never easy_localization's `context.localizationDelegates`.
  List<LocalizationsDelegate<dynamic>> get appLocalizationDelegates => [
    EasyLocalization.of(this)!.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];
}

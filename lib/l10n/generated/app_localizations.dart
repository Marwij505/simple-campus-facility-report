// ignore_for_file: deprecated_member_use
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_id.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('id'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Campus Facility Report'**
  String get appTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'A better campus starts with a report.'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Report campus cleanliness and facility issues, then follow their progress.'**
  String get welcomeBody;

  /// No description provided for @enterApp.
  ///
  /// In en, this message translates to:
  /// **'Enter reporting service'**
  String get enterApp;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @submitReport.
  ///
  /// In en, this message translates to:
  /// **'Submit Report'**
  String get submitReport;

  /// No description provided for @newReport.
  ///
  /// In en, this message translates to:
  /// **'New Report'**
  String get newReport;

  /// No description provided for @reportDetail.
  ///
  /// In en, this message translates to:
  /// **'Report Detail'**
  String get reportDetail;

  /// No description provided for @reportSummary.
  ///
  /// In en, this message translates to:
  /// **'Report Summary'**
  String get reportSummary;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location Title'**
  String get locationTitle;

  /// No description provided for @issueDetail.
  ///
  /// In en, this message translates to:
  /// **'Issue Detail'**
  String get issueDetail;

  /// No description provided for @facilityType.
  ///
  /// In en, this message translates to:
  /// **'Facility Type'**
  String get facilityType;

  /// No description provided for @cleanliness.
  ///
  /// In en, this message translates to:
  /// **'Cleanliness'**
  String get cleanliness;

  /// No description provided for @electricity.
  ///
  /// In en, this message translates to:
  /// **'Electricity & Air Conditioning'**
  String get electricity;

  /// No description provided for @classroom.
  ///
  /// In en, this message translates to:
  /// **'Classroom Facilities'**
  String get classroom;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @handling.
  ///
  /// In en, this message translates to:
  /// **'Handling'**
  String get handling;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @captureLocation.
  ///
  /// In en, this message translates to:
  /// **'Capture coordinates'**
  String get captureLocation;

  /// No description provided for @locationRequired.
  ///
  /// In en, this message translates to:
  /// **'Capture coordinates before submitting.'**
  String get locationRequired;

  /// No description provided for @deviceLocation.
  ///
  /// In en, this message translates to:
  /// **'Device coordinates captured.'**
  String get deviceLocation;

  /// No description provided for @campusFallback.
  ///
  /// In en, this message translates to:
  /// **'Location unavailable. Using the campus reference point, not a device measurement.'**
  String get campusFallback;

  /// No description provided for @unknownLocation.
  ///
  /// In en, this message translates to:
  /// **'No coordinates supplied by the sample service.'**
  String get unknownLocation;

  /// No description provided for @campusLocation.
  ///
  /// In en, this message translates to:
  /// **'Campus reference point (fallback)'**
  String get campusLocation;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @deleteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete this report? This removes the local record after the server responds.'**
  String get deleteQuestion;

  /// No description provided for @emptyReports.
  ///
  /// In en, this message translates to:
  /// **'No reports yet. Create your first report.'**
  String get emptyReports;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading reports...'**
  String get loading;

  /// No description provided for @loadError.
  ///
  /// In en, this message translates to:
  /// **'Could not load reports. Check the connection and retry. Stored data has not been overwritten.'**
  String get loadError;

  /// No description provided for @operationError.
  ///
  /// In en, this message translates to:
  /// **'The operation failed. Check the connection or storage, then retry.'**
  String get operationError;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Report submitted and saved.'**
  String get saved;

  /// No description provided for @deleted.
  ///
  /// In en, this message translates to:
  /// **'Report deleted.'**
  String get deleted;

  /// No description provided for @statusSaved.
  ///
  /// In en, this message translates to:
  /// **'Report status saved.'**
  String get statusSaved;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field cannot be empty.'**
  String get requiredField;

  /// No description provided for @enterLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Example: Air conditioner in Room 304'**
  String get enterLocationTitle;

  /// No description provided for @enterIssueDetail.
  ///
  /// In en, this message translates to:
  /// **'Describe the issue. Your student ID is added automatically.'**
  String get enterIssueDetail;

  /// No description provided for @status.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get status;

  /// No description provided for @updateStatus.
  ///
  /// In en, this message translates to:
  /// **'Update Status'**
  String get updateStatus;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Reporter Profile'**
  String get profile;

  /// No description provided for @studentId.
  ///
  /// In en, this message translates to:
  /// **'Student ID'**
  String get studentId;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @classLabel.
  ///
  /// In en, this message translates to:
  /// **'Class'**
  String get classLabel;

  /// No description provided for @packageLabel.
  ///
  /// In en, this message translates to:
  /// **'Exam Package'**
  String get packageLabel;

  /// No description provided for @evenId.
  ///
  /// In en, this message translates to:
  /// **'Even student ID'**
  String get evenId;

  /// No description provided for @sampleData.
  ///
  /// In en, this message translates to:
  /// **'Sample service data'**
  String get sampleData;

  /// No description provided for @storageNote.
  ///
  /// In en, this message translates to:
  /// **'Reports and status changes are saved on this device. The online service simulates changes.'**
  String get storageNote;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'This report is no longer available.'**
  String get notFound;

  /// No description provided for @processing.
  ///
  /// In en, this message translates to:
  /// **'Processing...'**
  String get processing;

  /// No description provided for @allReports.
  ///
  /// In en, this message translates to:
  /// **'Total Reports'**
  String get allReports;

  /// No description provided for @locationPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Coordinates are requested only when you press the location button.'**
  String get locationPrivacy;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'id'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'id':
      return AppLocalizationsId();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

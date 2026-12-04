import 'dart:io';

import 'package:google_sign_in/google_sign_in.dart';

// MARK: - GoogleSignInFactory

/// iOS reads the Google client id from ios/Runner/GoogleService-Info.plist.
/// The macOS target ships no such plist and no GIDClientID, so GIDSignIn
/// raised "No active configuration" as an NSException; google_sign_in_ios
/// re-raises it (`[e raise]`) and the Mac app aborted (Crashlytics a9c6f580,
/// SIGABRT _objc_terminate right after opening Settings > Login).
///
/// Same bundle id on both platforms (com.gambit.meusgastos), so macOS uses the
/// iOS OAuth client; its reversed id is registered as a URL scheme in
/// macos/Runner/Info.plist, as on iOS.
class GoogleSignInFactory {
  GoogleSignInFactory._();

  static const String _appleClientId =
      '984231457254-p0hedpgojfqothrgmpumbjp5elcmb3c4.apps.googleusercontent.com';

  static GoogleSignIn create() {
    if (Platform.isMacOS) {
      return GoogleSignIn(clientId: _appleClientId);
    }
    return GoogleSignIn();
  }
}

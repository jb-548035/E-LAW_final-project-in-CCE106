import 'package:flutter/foundation.dart' show kIsWeb;

/// Set your Google OAuth client ID for web here.
/// Replace the placeholder with your actual client ID from Firebase/GCP.
const String googleWebClientId = 'YOUR_CLIENT_ID.apps.googleusercontent.com';

bool get hasGoogleWebClientId =>
    kIsWeb &&
    googleWebClientId.isNotEmpty &&
    !googleWebClientId.startsWith('YOUR_');

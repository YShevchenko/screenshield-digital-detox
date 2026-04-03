import 'package:shared_preferences/shared_preferences.dart';
import '../core/constants.dart';

class ConsentService {
  bool _consentGiven = false;

  bool get consentGiven => _consentGiven;

  Future<void> loadConsent() async {
    final prefs = await SharedPreferences.getInstance();
    _consentGiven = prefs.getBool(AppConstants.keyConsentGiven) ?? false;
  }

  Future<void> giveConsent() async {
    _consentGiven = true;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyConsentGiven, true);
  }

  Future<void> revokeConsent() async {
    _consentGiven = false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyConsentGiven, false);
  }
}

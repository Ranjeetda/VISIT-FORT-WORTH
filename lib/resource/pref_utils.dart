import 'dart:ffi';

import 'package:forth_worth/resource/shared_preferences.dart';


class PrefUtils {

  static String? setLoggedIn(bool isTrue) {
    Prefs.prefs!.setBool('isLogin', isTrue);
  }

  static bool isLoggedIn() {
    bool? isLogin = Prefs.prefs?.getBool('isLogin');
    return isLogin ?? false;
  }

  static String? setisVeg(bool isTrue) {
    Prefs.prefs!.setBool('isVeg', isTrue);
  }

  static bool isVeg() {
    bool? isLogin = Prefs.prefs?.getBool('isVeg');
    return isLogin ?? false;
  }


  static String? setSeenOnboarding(bool isTrue) {
    Prefs.prefs!.setBool('seenOnboarding', isTrue);
  }

  static bool isSeenOnboarding() {
    bool? isSeen = Prefs.prefs?.getBool('seenOnboarding');
    return isSeen ?? false;
  }


  static String? setRebember(bool isTrue) {
    Prefs.prefs!.setBool('isRebember', isTrue);
  }

  static bool isRebember() {
    bool? isRebember = Prefs.prefs?.getBool('isRebember');
    return isRebember ?? false;
  }

  static void setFcmTokenRegistered(bool isRegistered) {
    Prefs.prefs!.setBool("is_fcm_token_registered", isRegistered);
  }

  static bool? getFcmTokenRegistered() {
    final bool value =
        Prefs.prefs!.getBool("is_fcm_token_registered") ?? false;
    return value;
  }

  static String? setRole(String role) {
    Prefs.prefs!.setString("role", role);
  }

  static String getRole() {
    final String? value = Prefs.prefs!.getString("role");
    return value ?? '';
  }

  static String? setPhoneNo(String phone) {
    Prefs.prefs!.setString("phone", phone);
  }

  static String getPhoneNo() {
    final String? value = Prefs.prefs!.getString("phone");
    return value ?? '';
  }

  static String? setisActive(bool isActive) {
    Prefs.prefs!.setBool('isActive', isActive);
  }

  static bool isActive() {
    bool? isActive = Prefs.prefs?.getBool('isActive');
    return isActive ?? false;
  }

  static String? setisVerify(bool isVerify) {
    Prefs.prefs!.setBool('isVerify', isVerify);
  }

  static bool isVerify() {
    bool? isActive = Prefs.prefs?.getBool('isVerify');
    return isActive ?? false;
  }


  static String? setId(String id) {
    Prefs.prefs!.setString("id", id);
  }

  static String getId() {
    final String? value = Prefs.prefs!.getString("id");
    return value ?? '';
  }

  static String? setPage(String page) {
    Prefs.prefs!.setString("page", page);
  }

  static String getPage() {
    final String? value = Prefs.prefs!.getString("id");
    return value ?? '';
  }

  static String? setProfileImage(String profileImage) {
    Prefs.prefs!.setString("profileImage", profileImage);
    return null;
  }

  static String getProfileImage() {
    final String? value = Prefs.prefs!.getString("profileImage");
    return value ?? '';
  }


  static String? setToken(String token) {
    Prefs.prefs!.setString("token", token);
    return null;
  }

  static String getToken() {
    final String? value = Prefs.prefs!.getString("token");
    return value ?? '';
  }

  static String? setEmail(String email) {
    Prefs.prefs!.setString("email", email);
    return null;
  }

  static String getEmail() {
    final String? value = Prefs.prefs!.getString("email");
    return value ?? '';
  }

  static String? setName(String name) {
    Prefs.prefs!.setString("name", name);
    return null;
  }

  static String getName() {
    final String? value = Prefs.prefs!.getString("name");
    return value ?? '';
  }

  static String? setAddress(String address) {
    Prefs.prefs!.setString("address", address);
    return null;
  }

  static String getAddress() {
    final String? value = Prefs.prefs!.getString("address");
    return value ?? '';
  }

  static String? setPincode(String pincode) {
    Prefs.prefs!.setString("pincode", pincode);
    return null;
  }

  static String getPincode() {
    final String? value = Prefs.prefs!.getString("pincode");
    return value ?? '';
  }

  static String? setUserId(String userId) {
    Prefs.prefs!.setString("userId", userId);
    return null;
  }

  static String getUserId() {
    final String? value = Prefs.prefs!.getString("userId");
    return value ?? '';
  }



  static bool? setTheme(bool theme) {
    Prefs.prefs!.setBool("theme", theme);
  }

  static bool? getTheme() {
    final bool? value = Prefs.prefs!.getBool("theme");
    return value;
  }


  static Future<void> clearPreferences() async {
    if (Prefs.prefs != null) {
      await Prefs.prefs!.clear();  // Clear preferences
      print("Preferences cleared successfully.");
    } else {
      print("Error: SharedPreferences instance is null.");
    }
  }
}

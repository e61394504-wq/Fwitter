import 'package:pix/model/link_media_info.dart';
import 'dart:convert';
import 'package:pix/model/user.dart';
// import 'package:shared_preferences/shared_preferences.dart'; // Disabled for build

class SharedPreferenceHelper {
  SharedPreferenceHelper._internal();
  static final SharedPreferenceHelper _singleton =
      SharedPreferenceHelper._internal();

  factory SharedPreferenceHelper() {
    return _singleton;
  }

  Future<String?> getUserName() async {
    // return (await SharedPreferences.getInstance())
    //     .getString(UserPreferenceKey.UserName.toString());
    return null; // Disabled for build
  }

  Future clearPreferenceValues() async {
    // (await SharedPreferences.getInstance()).clear();
    // Disabled for build
  }

  Future<bool> saveUserProfile(UserModel user) async {
    // return (await SharedPreferences.getInstance()).setString(
    //     UserPreferenceKey.UserProfile.toString(), json.encode(user.toJson()));
    return true; // Disabled for build
  }

  Future<UserModel?> getUserProfile() async {
    // final String? jsonString = (await SharedPreferences.getInstance())
    //     .getString(UserPreferenceKey.UserProfile.toString());
    // if (jsonString == null) return null;
    // return UserModel.fromJson(json.decode(jsonString));
    return null; // Disabled for build
  }

  Future<bool> saveLinkMediaInfo(String key, LinkMediaInfo model) async {
    // return (await SharedPreferences.getInstance())
    //     .setString(key, json.encode(model.toJson()));
    return true; // Disabled for build
  }

  Future<LinkMediaInfo?> getLinkMediaInfo(String key) async {
    // final String? jsonString =
    //     (await SharedPreferences.getInstance()).getString(key);
    // if (jsonString == null) {
    //   return null;
    // }
    // return LinkMediaInfo.fromJson(json.decode(jsonString));
    return null; // Disabled for build
  }
}

enum UserPreferenceKey { AccessToken, UserProfile, UserName, IsFirstTimeApp }

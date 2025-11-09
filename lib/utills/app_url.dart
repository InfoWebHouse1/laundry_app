// ignore_for_file: non_constant_identifier_names

class AppUrl {
  //todo: get apis
  //static var BASE_URL = "https://jetexappdemo.jirlie.com";
  static var BASE_URL = "https://jetex.jirlie.com";
  static var LOGIN_END_POINTS = "$BASE_URL/api/method/login";
  static var LOGEDIN_USER_END_POINTS = "$BASE_URL/api/method/frappe.auth.get_logged_user";
  static var UNIFORM_END_POINTS = '$BASE_URL/api/resource/Uniform';
  static var LAUDARY_SCREEN_CARD_DATA = '$BASE_URL/api/resource/Laundry%20Request?fields=["name","workflow_state"]';
  static var COMPLAINT_SCREEN_CARD_DATA = '$BASE_URL/api/resource/Complain?fields=["name","workflow_state"]';
  static var DAMAGE_SCREEN_CARD_DATA = '$BASE_URL/api/resource/Damage?fields=["name","workflow_state"]';


  //todo: post apis


  //todo: api keys and secret
  static var API_KEY = "dc6e62d728047a9";
  static var API_SECRET = "15c8ec4e2c2ccb5";
}

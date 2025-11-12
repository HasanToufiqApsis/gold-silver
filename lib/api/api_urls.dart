
class ApiUrls {
  ApiUrls._();

  ///TODO configure base url from [baseUrl] == [butterflyDevUrl] or [butterflyLiveUrl] or [butterflyLocalUrl]
  static const baseUrl = butterflyDevUrl;

  static const butterflyLiveUrl = "https://fieldforceapi.butterflygroupbd.com";
  static const butterflyUatUrl = "https://devfieldforceapi.butterflygroupbd.com";
  static const butterflyDevUrl = "http://192.168.20.16:8060";

  static const loginUrl = "$baseUrl/auth/login";
}

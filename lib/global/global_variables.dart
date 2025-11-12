
class GlobalVariables {
  GlobalVariables._();


  static String targetUser='';
  static Map syncObj = {};
  // static UserModel? userModel;
  static const maxFileSize = 2; //in mb
  static String? profilePic;
  static Map<String, String> header = {
    'Content-Type': 'application/json',
  };

  // static init({UserModel? userModel, String? token, String? refreshToken}) {
  //   GlobalVariables.userModel = userModel;
  //   if (token != null) {
  //     GlobalVariables.header['Authorization'] = "Bearer $token";
  //   }
  //   if (refreshToken != null) {
  //     GlobalVariables.header["refreshToken"] = refreshToken;
  //   }
  // }

  static setProfilePic({String? image})
  {
    profilePic=image;
  }

  static initSyncObject({required Map sync}) {
    syncObj = sync;
  }

  static const List acceptedImageFormats = ['jpg', 'jpeg', 'png'];
  static const List acceptedFileFormats = ['pdf'];
}

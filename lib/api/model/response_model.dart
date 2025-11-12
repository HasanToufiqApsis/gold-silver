class ResponseModel {
  bool success;
  String message;
  dynamic body;

  ResponseModel({
    this.success = false,
    this.message='',
    this.body,
  });

  ResponseModel get noInternetResponse => ResponseModel(message: 'No internet connection!');
}

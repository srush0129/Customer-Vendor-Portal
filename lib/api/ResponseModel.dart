class ResponseModel{
  String? successMessage;
  int statusCode = 0;
  String? errorMessage;
  dynamic data;

  ResponseModel({this.successMessage, required this.statusCode, this.errorMessage, this.data});
}
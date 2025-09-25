import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;

import '../Common/common_methods.dart';
import 'ResponseModel.dart';

class ApiMethods {
  CommonMethods commonMethods = CommonMethods();
  GetStorage box = GetStorage();

  Future<ResponseModel> getApi(String url, String methodName) async {
    ResponseModel responseModel = new ResponseModel(statusCode: 0);
    if (Get.isDialogOpen != null && !Get.isDialogOpen!) {
      Get.dialog(const Center(child: CircularProgressIndicator()), barrierDismissible: false);
    }
    print(' Api URL :: '+ url+ " :::::: " + methodName);

    var client = http.Client();
    try {
      final response = await client.get(
        Uri.parse(url),
        headers: commonMethods.getRequestHeader(),
      );
      if (response.statusCode == 200) {
        var jsonResponse = jsonDecode(response.body);
        print("Method Name ::::::" + methodName + " ::::: Response ::::::" + jsonResponse.toString());
        responseModel.data = jsonResponse;
        responseModel.statusCode = 200;
        responseModel.successMessage = "Success";
        client.close();
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      } else if (response.statusCode == 400) {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['error']['message'];
        errorMessage = errorMessage.split(' CorrelationId:')[0].trim();
        responseModel.errorMessage = errorMessage;
        responseModel.statusCode = response.statusCode;
        responseModel.data = response.body;
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      } else if (response.statusCode == 401) {
        await commonMethods.getRequestHeader();
        return getApi(url, methodName);
      } else {
        print('Request failed with status: ${response.statusCode}.');
        responseModel.data = response.body;
        responseModel.statusCode = response.statusCode;
        responseModel.errorMessage = "Error";
        client.close();
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      }
    } catch (ex) {
      client.close();
      if (Get.isDialogOpen != null && !Get.isDialogOpen!) {
        Get.back();
      }
      responseModel.data = "Exception";
      responseModel.statusCode = 1111;
      responseModel.errorMessage = ex.toString();
      print(ex.toString());
      return responseModel;
    }
  }

  Future<ResponseModel> postApi(String url, dynamic req, String methodName) async {
    ResponseModel responseModel = ResponseModel(statusCode: 0);
    if (Get.isDialogOpen != null && !Get.isDialogOpen!) {
      Get.dialog(Center(child: CircularProgressIndicator()), barrierDismissible: false);
    }
    var client = http.Client();
    print("Request Body ::::" + req.toString());
    GetUtils.printFunction(' Api URL :: ', url, " :::::: " + methodName);
    try {
      var response = await client.post(Uri.parse(url),
          headers: commonMethods.getRequestHeader(), body: json.encode(req));

      if (response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        print("Method Name ::::::" +
            methodName +
            " ::::: Response ::::::" +
            jsonResponse.toString());
        responseModel.data = jsonResponse;
        responseModel.statusCode = 201;
        responseModel.successMessage = "Success";
        client.close();
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      } else if (response.statusCode == 204) {
        print("Method Name ::::::" +
            methodName +
            " ::::: Response ::::::" +
            response.reasonPhrase.toString());
        var headerString = response.headers["odata-entityid"];
        var contactId =
        (headerString.toString()?.split('(').last)?.replaceAll(')', '');
        responseModel.data = contactId.toString();
        responseModel.statusCode = response.statusCode;
        responseModel.successMessage = "Success";
        client.close();
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      } else if (response.statusCode == 401) {
        commonMethods.getRequestHeader();
        return postApi(url, req, methodName);
      } else if (response.statusCode == 400) {
        Map<String, dynamic> errorResponse = json.decode(response.body);
        String errorMessage = errorResponse['error']['message'];
        errorMessage = errorMessage.split(' CorrelationId:')[0].trim();
        responseModel.errorMessage = errorMessage;
        responseModel.statusCode = response.statusCode;
        responseModel.data = response.body;
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      }
      else {
        print('Request failed with status: ${response.statusCode}.');
        responseModel.data = response.body;
        responseModel.statusCode = response.statusCode;
        responseModel.errorMessage = response.body;
        client.close();
        if (Get.isDialogOpen!) {
          Get.back();
        }
        return responseModel;
      }
    } catch (ex) {
      client.close();
      if (Get.isDialogOpen!) {
        Get.back();
      }
      responseModel.data = "Exception";
      responseModel.statusCode = 1111;
      responseModel.errorMessage = ex.toString();
      print(ex.toString());
      return responseModel;
    }
  }
}

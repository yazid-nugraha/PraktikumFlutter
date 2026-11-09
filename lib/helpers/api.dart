import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class Api {
  Future<dynamic> post(dynamic url, dynamic data) async {
    Uri uri = url is Uri ? url : Uri.parse(url.toString());
    try {
      final response = await http.post(
        uri,
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: "application/json",
          HttpHeaders.acceptHeader: "application/json",
        },
      );
      return _returnResponse(response);
    } on SocketException {
      throw Exception("Tidak ada koneksi internet / Server tidak terjangkau");
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> get(dynamic url) async {
    Uri uri = url is Uri ? url : Uri.parse(url.toString());
    try {
      final response = await http.get(
        uri,
        headers: {
          HttpHeaders.acceptHeader: "application/json",
        },
      );
      return _returnResponse(response);
    } on SocketException {
      throw Exception("Tidak ada koneksi internet / Server tidak terjangkau");
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> put(dynamic url, dynamic data) async {
    Uri uri = url is Uri ? url : Uri.parse(url.toString());
    try {
      final response = await http.put(
        uri,
        body: jsonEncode(data),
        headers: {
          HttpHeaders.contentTypeHeader: "application/json",
          HttpHeaders.acceptHeader: "application/json",
        },
      );
      return _returnResponse(response);
    } on SocketException {
      throw Exception("Tidak ada koneksi internet / Server tidak terjangkau");
    } catch (e) {
      rethrow;
    }
  }

  Future<dynamic> delete(dynamic url) async {
    Uri uri = url is Uri ? url : Uri.parse(url.toString());
    try {
      final response = await http.delete(
        uri,
        headers: {
          HttpHeaders.acceptHeader: "application/json",
        },
      );
      return _returnResponse(response);
    } on SocketException {
      throw Exception("Tidak ada koneksi internet / Server tidak terjangkau");
    } catch (e) {
      rethrow;
    }
  }

  dynamic _returnResponse(http.Response response) {
    if (response.body.isEmpty) {
      return null;
    }
    try {
      return jsonDecode(response.body);
    } catch (e) {
      throw Exception("Gagal mengurai respons: ${response.body}");
    }
  }
}

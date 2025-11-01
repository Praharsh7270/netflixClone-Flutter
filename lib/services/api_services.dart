import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:netflixclone/common/utils.dart';
import 'package:netflixclone/models/UpcommingModel.dart';

const baseUrl = "https://api.themoviedb.org/3/";
late String endpoint;

class ApiServices {
  Future<UpcommingModel> getUpcommingModel() async {
    endpoint = "movie/upcoming";
    // Use Uri.https to build the URL reliably.
    final uri = Uri.https('api.themoviedb.org', '/3/movie/upcoming', {'api_key': apikey});

    try {
      // Quick DNS check from the app process to help diagnose lookup failures.
      final lookup = await InternetAddress.lookup('api.themoviedb.org');
      log('DNS lookup result: $lookup');

      final response = await http.get(
        uri,
        headers: {"accept": "application/json"},
      );

      if (response.statusCode == 200) {
        log("Success");
        return UpcommingModel.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
      }

      throw Exception("Failed to load upcoming movies: ${response.statusCode}");
    } on SocketException catch (e) {
      // Re-throw after logging to preserve the original behavior but provide
      // clearer diagnostics in logs.
      log('SocketException during API call: ${e.message}');
      rethrow;
    } catch (e, st) {
      log('Error fetching upcoming movies: $e\n$st');
      rethrow;
    }
  }
}
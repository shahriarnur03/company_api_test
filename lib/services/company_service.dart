import 'dart:convert';
import 'package:company_api_test/models/company.dart';
import 'package:http/http.dart' as http;

class CompanyService {
  final baseUrl = "https://retoolapi.dev/531smT/";

  Future<List<Company>> getAllCompany() async {
    try {
      final url = '${baseUrl}company';
      final uri = Uri.parse(url);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body) as List;
        final company = json.map((e) {
          return Company.fromMap(e);
        }).toList();
        return company;
      } else {
        throw Exception(
          "Error occurred with status code ${response.statusCode}",
        );
      }
    } catch (e) {
      print("Error occurred: ${e.toString()}");
      return [];
    }
  }

  Future<bool> createCompany(Company company) async {
    try {
      final url = '${baseUrl}company';
      final uri = Uri.parse(url);
      final response = await http.post(
        uri,
        body: jsonEncode(company.toMap()),
        headers: {'Content-Type': 'application/json'},
      );
      return response.statusCode == 201;
    } catch (e) {
      print("Error occurred: ${e.toString()}");
      return false;
    }
  }

  Future<bool> deleteCompany(int id) async {
    try {
      final url = '${baseUrl}company/$id';
      final uri = Uri.parse(url);
      final response = await http.delete(uri);
      return response.statusCode == 200;
    } catch (e) {
      print("Error occurred: ${e.toString()}");
      return false;
    }
  }

  Future<bool> updateCompany(Company company) async {
    try {
      final url = '${baseUrl}company/${company.id}';
      final uri = Uri.parse(url);
      final response = await http.put(
        uri,
        body: jsonEncode(company.toMap()),
        headers: {'Content-Type': 'application/json'},
      );
      return response.statusCode == 200;
    } catch (e) {
      print("Error occurred: ${e.toString()}");
      return false;
    }
  }
}

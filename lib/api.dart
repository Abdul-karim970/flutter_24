// APIs crud functions
import 'dart:convert';

import 'package:http/http.dart' as http;

String baseUrl = 'https://jsonplaceholder.typicode.com/';

// Fetch all data from the API
Future<List<dynamic>> getAll() async {
  http.Response response = await http.get(Uri.parse('${baseUrl}posts'));
  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load data');
  }
}
// Fetch single data from the API
Future<Map<String, dynamic>> getSingle(int id) async {
  http.Response response = await http.get(Uri.parse('${baseUrl}posts/$id'));
  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to load data');
  }
}
// Create data in the API
Future<Map<String, dynamic>> createData(Map<String, dynamic> data) async {
  http.Response response = await http.post(
    Uri.parse('${baseUrl}posts'),
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode(data),
  );
  if (response.statusCode == 201) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to create data');
  }
}

// Update data in the API
Future<Map<String, dynamic>> updateData(int id, Map<String, dynamic> data) async {
  http.Response response = await http.put(
    Uri.parse('${baseUrl}posts/$id'),
    headers: {'Content-Type': 'application/json; charset=UTF-8'},
    body: jsonEncode(data),
  );
  if (response.statusCode == 200) {
    return jsonDecode(response.body);
  } else {
    throw Exception('Failed to update data');
  }
}
// Delete data from the API
Future<void> deleteData(int id) async {
  http.Response response = await http.delete(Uri.parse('${baseUrl}posts/$id'));
  if (response.statusCode != 200) {
    throw Exception('Failed to delete data');
  }
}
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:leave_application/model/leaves.dart';

class Api {
  static final String _baseUrl = "http://localhost:3001/api";

  Future<http.Response> addLeave(Leaves leave) async {
    final url = Uri.parse("$_baseUrl/addLeave");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(leave.toMap()),
    );

    return response;
  }
 Future<List<Leaves>> fetchLeaves() async {
  final url = Uri.parse("$_baseUrl/getLeaves");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    List<dynamic> data = jsonDecode(response.body);

    return data.map((item) => Leaves.fromMap(item)).toList();
  } else {
    throw Exception("Failed to load leaves");
  }
}

}

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class ApiService {
  static Future<List<Map<String, dynamic>>> predict(File imageFile) async {
    final url = Uri.parse('http://10.75.35.5:5000/predict');
    var request = http.MultipartRequest('POST', url);

    // Add the image file to the request
    request.files.add(
      await http.MultipartFile.fromPath(
        'file',
        imageFile.path,
      ),
    );

    // Send the request
    final streamedResponse = await request.send();
    final response = await http.Response.fromStream(streamedResponse);

    // Log the response for debugging
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // Ensure the response has the expected structure
      if (data is List) {
        return List<Map<String, dynamic>>.from(data);
      } else if (data is Map<String, dynamic> && data.containsKey('detections')) {
        return List<Map<String, dynamic>>.from(data['detections']);
      } else {
        throw Exception('Unexpected response format');
      }
    } else {
      throw Exception('Failed to analyze image. Status: ${response.statusCode}');
    }
  }
}

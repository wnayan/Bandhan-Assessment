// // import 'dart:convert';
// // import 'dart:io';
// // import 'package:http/http.dart' as http;

// // class ApiService {
// //   static Future<List<Map<String, dynamic>>> predict(File imageFile) async {
// //     final request = http.MultipartRequest(
// //       'POST',
// //       Uri.parse("http://10.75.35.5:5000/predict"),
// //     );
// //     request.files.add(
// //       await http.MultipartFile.fromPath('file', imageFile.path),
// //     );

// //     final response = await request.send();

// //     if (response.statusCode == 200) {
// //       final responseData = await response.stream.bytesToString();
// //       final jsonData = json.decode(responseData);
// //       return List<Map<String, dynamic>>.from(jsonData);
// //     } else {
// //       throw Exception('Failed to analyze image');
// //     }
// //   }
// // }


// // import 'dart:async';
// // import 'dart:convert';
// // import 'dart:developer';
// // import 'dart:io';
// // import 'package:http/http.dart' as http;

// // class ApiService {
// //   static const String _baseUrl = "http://10.75.35.5:5000";
// //   static const int _timeoutSeconds = 60;

// //   /// Send image to YOLOv8 API for object detection
// //   static Future<List<Map<String, dynamic>>> predict(File imageFile) async {
// //     try {
// //       // 1. Create multipart request
// //       final request = http.MultipartRequest(
// //         'POST',
// //         Uri.parse('$_baseUrl/predict'),
// //       );

// //       // 2. Attach image file
// //       request.files.add(
// //         await http.MultipartFile.fromPath(
// //           'file', 
// //           imageFile.path,
// //           filename: 'object_detection.jpg',
// //         ),
// //       );

// //       // 3. Send request with timeout
// //       final response = await request.send()
// //         .timeout(const Duration(seconds: _timeoutSeconds));


// //       // 4. Handle response
// //       if (response.statusCode == 200) {
// //         final data = await response.stream.bytesToString();
// //         return List<Map<String, dynamic>>.from(json.decode(data));
// //       } else {
// //         throw Exception('API Error: ${response.statusCode}');
// //       }
// //     } on TimeoutException {
// //       throw Exception('Request timed out. Check your connection.');
// //     } on SocketException {
// //       throw Exception('Network unavailable.');
// //     } catch (e) {
// //       throw Exception('Detection failed: ${e.toString()}');
// //     }
// //   }
// // }



// // api_service.dart
// import 'dart:convert';
// import 'dart:io';
// import 'package:http/http.dart' as http;

// class ApiService {
//   static Future<List<Map<String, dynamic>>> predict(File imageFile) async {
//     final url = Uri.parse('http://10.75.35.5:5000/predict');
//     var request = http.MultipartRequest('POST', url);
//     request.files.add(await http.MultipartFile.fromPath('image', imageFile.path));

//     final streamedResponse = await request.send();
//     final response = await http.Response.fromStream(streamedResponse);

//     print('Status code: ${response.statusCode}');
//     print('Response body: ${response.body}');

//     if (response.statusCode == 200) {
//       final data = json.decode(response.body);
//       return List<Map<String, dynamic>>.from(data['detections'] ?? []);
//     } else {
//       throw Exception('Failed to analyze image. Status: ${response.statusCode}');
//     }
//   }
// }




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

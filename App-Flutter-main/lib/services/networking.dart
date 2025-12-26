import 'package:http/http.dart' as http;
import 'dart:convert';

class NetworkHelper {
  NetworkHelper(this.url);

  final String url;

  Future getData() async {
    try {
      http.Response response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        String data = response.body;
        return jsonDecode(data);
      } else {
        print('Erreur API : ${response.statusCode}');
        print('Message : ${response.body}');
        return null;
      }
    } catch (e) {
      print('Erreur réseau : $e');
      return null;
    }
  }
}

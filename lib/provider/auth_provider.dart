import 'package:flutter/foundation.dart';
import 'package:http/http.dart';

class AuthProvider with ChangeNotifier {

  bool _loading = false;
  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }

  bool _obsecure=true;
  bool get obsecure => _obsecure;
  setObsecure(){
    _obsecure=!_obsecure;
    notifyListeners();
  }

  void login(String email, String password) async {

    setLoading(true);

    try {
      Response response = await post(
        Uri.parse(
          "https://68b0fbe23b8db1ae9c055318.mockapi.io/api/v1/register",
        ),
        body: {"email": email, "password": password},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {

        setLoading(false);

        print("Successfully");
      } else {

        setLoading(false);

        print("Failed");
      }

    } catch (e) {
      setLoading(false);
      print(e.toString());
    }
  }
}

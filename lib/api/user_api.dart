import '/models/user.dart';
import 'api.dart';

class UserApi {
  static Future<dynamic> getUser(id) async {
    final response = await Api.get('me/$id');
    if (response.statusCode == 200) {
      UserModel user = UserModel.fromjson(response.body);
      return user;
    } else {
      return null;
    }
  }

  static Future<bool> updateUser(int id, Map<String, dynamic> data) async {
    final response = await Api.update(endpoint: 'users', id: id, data: data);
    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}

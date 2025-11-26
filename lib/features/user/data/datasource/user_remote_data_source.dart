import 'package:clean_arch/core/constants/api_endpoints.dart';
import 'package:clean_arch/core/network/api_service.dart';
import 'package:clean_arch/core/params/params.dart';
import 'package:clean_arch/features/user/data/models/user_model.dart';

class UserRemoteDataSource {
  Future<UserModel> getUser(UserParams params) async {
    final response = await ApiService().get(
      '${ApiEndpoints.users}${params.id}',
    );
    return UserModel.fromJson(response);
  }
}

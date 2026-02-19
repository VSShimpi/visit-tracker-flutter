import 'package:get/get.dart';
import '../core/services/auth_api_service.dart';
import '../core/services/local_storage_service.dart';
import '../routes/app_routes.dart';
import '../utils/app_snackbar.dart';

class AuthController extends GetxController {
  final AuthApiService _api = AuthApiService();
  final LocalStorageService _storage = LocalStorageService();

  Future<void> register(String email, String password) async {
    final user = await _api.register(email, password);
    if (user != null) {
      AppSnackbar.validation("Registered Successfully");
      Get.offAllNamed(AppRoutes.login);
    } else {
      AppSnackbar.validation("Email already exists");
    }
  }

  Future<void> login(String email, String password) async {
    final user = await _api.login(email, password);
    if (user != null) {
      _storage.saveSession(user.email);
      Get.offAllNamed(AppRoutes.home);
    } else {
      AppSnackbar.validation("Invalid Credentials");
    }
  }

  void logout() {
    _storage.clearSession();
    Get.offAllNamed(AppRoutes.login);
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'controllers/auth_controller.dart';
import 'controllers/profile_controller.dart';
import 'controllers/questionnaire_controller.dart';
import 'routes/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('session');
  await Hive.openBox('submissions');

  Get.put(AuthController());
  Get.put(QuestionnaireController());
  Get.put(ProfileController());

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  String getInitialRoute() {
    final box = Hive.box('session');
    final email = box.get('email');
    if (email != null) {
      return AppRoutes.home;
    } else {
      return AppRoutes.login;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: getInitialRoute(),
      getPages: AppRoutes.routes,
    );
  }
}

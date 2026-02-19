import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hive/hive.dart';
import 'package:taskapp/models/submission_model.dart';
import '../models/questionare_model.dart';
import '../core/services/questionnaire_api_service.dart';
import '../core/services/local_storage_service.dart';
import '../routes/app_routes.dart';
import '../utils/app_snackbar.dart';
import 'profile_controller.dart';

class QuestionnaireController extends GetxController {
  final QuestionnaireApiService apiService = QuestionnaireApiService();
  final LocalStorageService localStorage = LocalStorageService();

  var questionnaires = <QuestionnaireModel>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchQuestionnaires();
  }

  Future<void> fetchQuestionnaires() async {
    try {
      isLoading.value = true;
      final data = await apiService.getQuestionnaires();
      questionnaires.assignAll(data);
    } catch (e) {
      AppSnackbar.validation("Failed to load questionnaires");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> submitFullQuestionnaire(
    QuestionnaireModel questionnaire,
    List<String> answers,
  ) async {
    try {
      LocationPermission permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        AppSnackbar.validation("Location permission required");
        return;
      }
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        AppSnackbar.validation("Enable location service");
        return;
      }
      Position position = await Geolocator.getCurrentPosition();
      final email = Hive.box('session').get('email') ?? '';
      final submission = SubmissionModel(
        questionnaireId: questionnaire.id,
        questionnaireName: questionnaire.title,
        answers: answers,
        submittedAt: DateTime.now().toString(),
        latitude: position.latitude,
        longitude: position.longitude,
        email: email,
      );

      localStorage.saveSubmission(submission.toJson());
      if (Get.isRegistered<ProfileController>()) {
        Get.find<ProfileController>().loadSubmissions();
      }
      AppSnackbar.success("Questionnaire submitted successfully!");
      await Future.delayed(Duration(seconds: 1));
      Get.offAllNamed(AppRoutes.home);
    } catch (e) {
      AppSnackbar.validation("Submission failed: ${e.toString()}");
    }
  }
}

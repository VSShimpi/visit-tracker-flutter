import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/submission_model.dart';
import '../core/services/local_storage_service.dart';

class ProfileController extends GetxController {
  final LocalStorageService localStorage = LocalStorageService();
  var submissions = <SubmissionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadSubmissions();
  }

 void loadSubmissions() {
  final currentEmail = Hive.box('session').get('email') ?? '';
  final data = localStorage.getSubmissions();

  final filtered = data
      .map((e) => SubmissionModel.fromJson(Map<String, dynamic>.from(e)))
      .where((submission) => submission.email == currentEmail && submission.email.isNotEmpty)
      .toList();

  submissions.assignAll(filtered);
}
}

import 'package:hive/hive.dart';

class LocalStorageService {
  final sessionBox = Hive.box('session');
  final submissionBox = Hive.box('submissions');

  void saveSession(String email) {
    sessionBox.put('email', email);
  }

  String? getSession() {
    return sessionBox.get('email');
  }

  void clearSession() {
    sessionBox.clear();
  }

  void saveSubmission(Map<String, dynamic> data) {
    submissionBox.add(data);
  }

  List getSubmissions() {
    return submissionBox.values.toList();
  }
}

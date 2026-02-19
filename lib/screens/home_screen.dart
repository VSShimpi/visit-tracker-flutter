import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/questionnaire_controller.dart';
import '../routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  final QuestionnaireController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Questionnaires"),
        actions: [
          IconButton(
            onPressed: () => Get.toNamed(AppRoutes.profile),
            icon: Icon(Icons.person),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        return ListView.builder(
          padding: EdgeInsets.all(16),
          itemCount: controller.questionnaires.length,
          itemBuilder: (context, index) {
            final q = controller.questionnaires[index];
            return Container(
              margin: EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                gradient: LinearGradient(
                  colors: [Colors.indigo.shade400, Colors.blueAccent],
                ),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.all(16),
                title: Text(
                  q.title,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  q.description,
                  style: TextStyle(color: Colors.white70),
                ),
                trailing: Icon(Icons.arrow_forward, color: Colors.white),
                onTap: () {
                  Get.toNamed(AppRoutes.questionnaire, arguments: q);
                },
              ),
            );
          },
        );
      }),
    );
  }
}

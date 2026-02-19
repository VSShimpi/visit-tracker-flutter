import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/questionnaire_controller.dart';
import '../models/questionare_model.dart';
import '../utils/app_snackbar.dart';

class QuestionnaireScreen extends StatefulWidget {
  @override
  _QuestionnaireScreenState createState() => _QuestionnaireScreenState();
}

class _QuestionnaireScreenState extends State<QuestionnaireScreen> {
  final QuestionnaireController controller = Get.find();

  late QuestionnaireModel questionnaire;

  Map<int, String> selectedAnswers = {};

  @override
  void initState() {
    super.initState();
    questionnaire = Get.arguments;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(questionnaire.title)),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: questionnaire.questions.length + 1,
        itemBuilder: (context, index) {
          if (index == questionnaire.questions.length) {
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: () {
                  if (selectedAnswers.length !=
                      questionnaire.questions.length) {
                    AppSnackbar.validation("Answer all questions");
                    return;
                  }
                  controller.submitFullQuestionnaire(
                    questionnaire,
                    selectedAnswers.values.toList(),
                  );
                },
                child: Text("Submit"),
              ),
            );
          }

          final question = questionnaire.questions[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            margin: EdgeInsets.only(bottom: 15),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    question.questionText,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),

                  ...question.options.map((option) {
                    return RadioListTile<String>(
                      value: option,
                      groupValue: selectedAnswers[index],
                      onChanged: (value) {
                        setState(() {
                          selectedAnswers[index] = value!;
                        });
                      },
                      title: Text(option),
                    );
                  }).toList(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';

import '../controllers/auth_controller.dart';
import '../controllers/profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  final ProfileController profileController = Get.find();
  final AuthController authController = Get.find();

  @override
  Widget build(BuildContext context) {
    final email = Hive.box('session').get('email') ?? '';
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text("Profile"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.indigo, Colors.blueAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black26,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person,
                        size: 40, color: Colors.indigo),
                  ),
                  SizedBox(height: 12),

                  Text(
                    email,
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 8),

                  Obx(() => Text(
                        "Total Filled: ${profileController.submissions.length}",
                        style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14),
                      )),
                ],
              ),
            ),

            SizedBox(height: 25),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Submission History",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: 10),
            Expanded(
              child: Obx(() {
                if (profileController.submissions.isEmpty) {
                  return Center(
                    child: Text(
                      "No Submissions Yet",
                      style: TextStyle(color: Colors.grey),
                    ),
                  );
                }

                return ListView.builder(
                  itemCount: profileController.submissions.length,
                  itemBuilder: (context, index) {
                    final s =
                        profileController.submissions[index];

                    return Container(
                      margin: EdgeInsets.only(bottom: 12),
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(15),
                        ),
                        elevation: 3,
                        child: ListTile(
                          contentPadding:
                              EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10),
                          leading: CircleAvatar(
                            backgroundColor:
                                Colors.indigo.shade100,
                            child: Icon(Icons.assignment,
                                color: Colors.indigo),
                          ),
                          title: Text(
                            s.questionnaireName,
                            style: TextStyle(
                                fontWeight:
                                    FontWeight.bold),
                          ),
                          subtitle: Text(
                              "Submitted: ${s.submittedAt}"),
                        ),
                      ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          authController.logout();
        },
        icon: Icon(Icons.logout),
        label: Text("Logout"),
      ),
    );
  }
}

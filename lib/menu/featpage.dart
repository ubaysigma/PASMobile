import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pasflutterapp/controller/featcontroller.dart';

class FeatPage extends StatelessWidget {
  FeatPage({super.key});

  final controller = Get.put(FeatPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Premier League"),
        centerTitle: true,
      ),
      body: Container(
        margin: const EdgeInsets.all(10),
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(child: CircularProgressIndicator());
          }

          final teamsList = controller.listModel.value?.teams;

          if (teamsList == null || teamsList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Data klub tidak tersedia"),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: controller.load,
                    child: const Text("Coba Lagi"),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            itemCount: teamsList.length,
            itemBuilder: (context, index) {
              final team = teamsList[index];

              return Card(
                elevation: 5,
                child: Container(
                  margin: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Image.network(
                        team.strBadge,
                        width: 60,
                        height: 60,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const SizedBox(
                              width: 60,
                              height: 60,
                              child: Icon(Icons.sports_soccer, size: 40),
                            ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              team.strTeam,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Stadion: ${team.strStadium}",
                              style: const TextStyle(fontSize: 14),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}

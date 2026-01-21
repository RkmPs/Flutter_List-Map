import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_map/list_materi.dart';
import 'package:list_map/map_materi.dart';


class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu dan List"),
      ),
      body: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: () {
                Get.to(() => ListMateri());
              },
              child: const Text("List"),
            ),
            ElevatedButton(
              onPressed: () {
                Get.to(() => MapMateri());
              },
              child: const Text("Map"),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

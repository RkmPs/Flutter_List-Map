import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_map/controller/home_controller.dart';

class MapMateri extends StatelessWidget {
  const MapMateri({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController lmc = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapel'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: lmc.addValue,
                    decoration: const InputDecoration(
                      hintText: 'Nama Mapel',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    lmc.addMapel(lmc.addValue.text);
                  },
                  child: const Text('Tambah'),
                ),
              ],
            ),

            const SizedBox(height: 16),
            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: lmc.listMapel.length,
                  itemBuilder: (context, index) {
                    final entry =
                        lmc.listMapel.entries.elementAt(index);

                    return ListTile(
                        leading: Text(entry.key),
                        title: Text(entry.value),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            lmc.removeMapel(entry.key);
                          },
                        ),
                    );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

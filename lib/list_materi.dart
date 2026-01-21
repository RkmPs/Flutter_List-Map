import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:list_map/controller/home_controller.dart';

class ListMateri extends StatelessWidget {
  const ListMateri({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController lmc = Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('List Siswa'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: lmc.addNamaSiswa,
                    decoration: const InputDecoration(
                      hintText: 'Nama siswa',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: () {
                    lmc.addSiswa(lmc.addNamaSiswa.text);
                  },
                  child: const Text('Tambah'),
                ),
              ],
            ),

            const SizedBox(height: 16),

            Expanded(
              child: Obx(() {
                return ListView.builder(
                  itemCount: lmc.siswaName.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                        leading: const Icon(Icons.person),
                        title: Text(lmc.siswaName[index]),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () {
                            lmc.removeSiswa(index);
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

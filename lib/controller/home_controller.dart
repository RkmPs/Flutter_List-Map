import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  // Text Controllers
  final TextEditingController editKelas = TextEditingController();
  final TextEditingController addNamaSiswa = TextEditingController();
  final TextEditingController addKey = TextEditingController();
  final TextEditingController addValue = TextEditingController();

  // State
  RxBool isOpen = true.obs;
  RxInt count = 8.obs;
  RxInt countMap = 0.obs;

  RxList<String> siswaName = <String>[].obs;
  RxMap<String, String> listMapel = <String, String>{}.obs;

  void tambahSiswa() {
    if (!isOpen.value) return;

    count.value++;
    if (count.value >= 38) {
      isOpen.value = false;
      Get.snackbar('Info', 'Jumlah siswa sudah maksimal');
    }
  }

  void kurangiSiswa() {
    if (count.value < 1) {
      Get.snackbar('Total', 'Jumlah siswa tidak boleh nol');
      return;
    }

    count.value--;
    isOpen.value = true;
  }

  void setIsOpen(bool open) {
    isOpen.value = open;
  }

  void addSiswa(String nama) {
    if (nama.isEmpty) return;

    siswaName.add(nama);
    addNamaSiswa.clear();
  }

  void removeSiswa(int index) {
    if (index >= 0 && index < siswaName.length) {
      siswaName.removeAt(index);
    }
  }

  void addMapel(String jnsMapel) {
    if (jnsMapel.isEmpty) return;
    countMap.value++;
    final String indexMap = countMap.value.toString();
    listMapel[indexMap] = jnsMapel;

    addValue.clear();
  }

  void removeMapel(String key) {
    listMapel.remove(key);
  }

}

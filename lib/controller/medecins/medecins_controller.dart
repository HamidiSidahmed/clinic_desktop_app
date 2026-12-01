import 'package:fellous_clinic/models/medecins/medecins_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:logger/logger.dart';

class MedecinsController extends GetxController {
  late Box<MedecinsModel> medecinsBox;
  List<String> medicinsNames = [];
  List<MedecinsModel> medicins = [];
  String? option = "";
  TextEditingController query = TextEditingController();
  String filter = "";
  @override
  void onInit() async {
    medecinsBox = await Hive.openBox("Medicins Box");
    if (medecinsBox.isEmpty) {
      await loadMedicines();
    }

    medicins = medecinsBox.values.toList();
    medicins.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    update();
    super.onInit();
  }

  Future addMedecin(MedecinsModel medecin) async {
    await medecinsBox.put(medecin.name, medecin);
    update();
  }

  Future updateList() async {
    medicins = medecinsBox.values.toList();
    medicins.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    update();
  }

  Future updateMedecin(String name, int id, String newName) async {
    for (var i = 0; i < medecinsBox.length; i++) {
      if (medecinsBox.getAt(i)!.name == name &&
          medecinsBox.getAt(i)!.id == id) {
        medecinsBox.putAt(i, MedecinsModel(id: id, name: newName));
      }
    }
    medicins = medecinsBox.values.toList();
    medicins.sort(
      (a, b) => a.name.compareTo(b.name),
    );
    update();
  }

  Future deleteMedecin(String name, int id) async {
    for (var i = 0; i < medecinsBox.length; i++) {
      if (medecinsBox.getAt(i)!.name == name &&
          medecinsBox.getAt(i)!.id == id) {
        medecinsBox.deleteAt(i);
      }
    }
    medicins = medecinsBox.values.toList();
    medicins.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    update();
  }

  void filterMedecinsList(String query) {
    query.isEmpty
        ? medicins = medecinsBox.values.toList()
        : medicins = medecinsBox.values
            .where(
              (element) =>
                  element.name.toLowerCase().startsWith(query.toLowerCase()),
            )
            .toList();
    medicins.sort(
      (a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()),
    );
    update();
  }

  Future<void> loadMedicines() async {
    try {
      // Load the file from assets
      final String content =
          await rootBundle.loadString('assets/medecins/cleaned_medicins.txt');

      // Split the content by line breaks and trim extra spaces
      List<String> lines =
          content.split('\n').map((line) => line.trim()).toList();

      // Remove empty lines
      List<String> cleanedMedicines =
          lines.where((line) => line.isNotEmpty).toList();

      // Open the Hive box for medicines (replace 'medicinesBox' with your Hive box name)

      // Store the cleaned medicine names in the Hive box
      for (int i = 0; i < cleanedMedicines.length; i++) {
        await addMedecin(MedecinsModel(
            id: i,
            name: cleanedMedicines[i])); // Storing medicine name in the box
      }

      Logger().i('Medicines stored successfully in Hive box.');
    } catch (e) {
      Logger().e('Error loading or storing medicines: $e');
    }
  }
}

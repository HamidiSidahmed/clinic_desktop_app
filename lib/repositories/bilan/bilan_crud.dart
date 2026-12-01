import 'package:fellous_clinic/models/bilan/bilan_model.dart';
import 'package:hive/hive.dart';

class BilanCrud {
  Future saveBilan(BilanModel bilan, Box<BilanModel> box) async {
    box.put(
        "${bilan.id}${bilan.name}${bilan.phone}${bilan.date.year}${bilan.date.month}${bilan.date.day}${bilan.date.hour}${bilan.date.minute}",
        bilan);
  }

  Future updateBilanAtIndex(
      Box<BilanModel> box, index, BilanModel bilan) async {
    box.putAt(index, bilan);
  }

  Future deleteBilanAtIndex(Box<BilanModel> box, index) async {
    box.deleteAt(index);
  }
}

import 'package:flutter/material.dart';
import 'package:kisilestirilebilir_not_defteri/model/not_model.dart';

class NotlarViewModel with ChangeNotifier {
  List<NotModel> notlar = [];

  NotlarViewModel() {
    NotModel notModel = NotModel(1, "BirinciNot", "icerik1", "kategori1");
    NotModel notModel2 = NotModel(2, "İkinciNot", "icerik2", "kategori2");
    NotModel notModel3 = NotModel(3, "ÜçüncüNot", "icerik3", "kategori3");
    notlar.add(notModel);
    notlar.add(notModel2);
    notlar.add(notModel3);
  }

void notEkle(NotModel notModel){
notlar.add(notModel);
notifyListeners();

}
void notSil(NotModel notModel){
  notlar.remove(notModel);
  notifyListeners();
}
  
}

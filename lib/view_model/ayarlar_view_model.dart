import 'package:flutter/material.dart';

class AyarlarViewModel with ChangeNotifier {
  bool _karanlikMod = false;

  bool get karanlikMod => _karanlikMod;

  void karanlikModDegistir(bool deger) {
    _karanlikMod = deger;
    notifyListeners();
  }

  double _yaziBoyutu = 16.0;
  double get yaziBoyutu => _yaziBoyutu;
  void yaziBoyutuDegistir(double deger) {
    _yaziBoyutu = deger;
    notifyListeners();
  }
}

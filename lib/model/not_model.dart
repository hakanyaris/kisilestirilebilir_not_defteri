import 'package:flutter/material.dart';

class NotModel with ChangeNotifier{
  int id;
  String baslik;
  String icerik;
  String kategori;
  
  NotModel(this.id,this.baslik,this.icerik,this.kategori);


}
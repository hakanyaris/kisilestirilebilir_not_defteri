import 'package:flutter/material.dart';
import 'package:kisilestirilebilir_not_defteri/view_model/ayarlar_view_model.dart';
import 'package:provider/provider.dart';

class AyarlarSayfasi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final ayarlarVM = context.read<AyarlarViewModel>();

    return Scaffold(
      appBar: AppBar(title: Text("Ayarlar")),
      body: _buildBody(ayarlarVM),
    );
  }

  Widget _buildBody(AyarlarViewModel ayarlarVM) {
    return Column(
      children: [
        SwitchListTile(
          value: ayarlarVM
              .karanlikMod, //Switch in şu anda açık mı kapalı mı olduğunu belirler
          title: Text("Karanlık Mod"),
          onChanged: (bool deger) {
            //Switch'in degerini degistirir.
            ayarlarVM.karanlikModDegistir(deger);
          },
        ),
        Divider(),
        Text(
          "Yazi Boyutu ${ayarlarVM.yaziBoyutu} pm",
          style: TextStyle(fontSize: ayarlarVM.yaziBoyutu),
        ),
        Slider(
          value: ayarlarVM.yaziBoyutu,
          onChanged: (double yeniDeger) {
            ayarlarVM.yaziBoyutuDegistir(yeniDeger);
          },
          min: 10,
          max: 30,
        ),
      ],
    );
  }
}

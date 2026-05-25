import 'package:flutter/material.dart';
import 'package:kisilestirilebilir_not_defteri/model/not_model.dart';
import 'package:kisilestirilebilir_not_defteri/view/ayarlar_sayfasi.dart';
import 'package:kisilestirilebilir_not_defteri/view_model/ayarlar_view_model.dart';
import 'package:kisilestirilebilir_not_defteri/view_model/notlar_view_model.dart';
import 'package:provider/provider.dart';

class BirinciSayfa extends StatefulWidget {
  const BirinciSayfa({super.key});

  @override
  State<BirinciSayfa> createState() => _BirinciSayfaState();
}

class _BirinciSayfaState extends State<BirinciSayfa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Notlarım"),
        actions: [
          IconButton(onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context) => AyarlarSayfasi()));}, icon: Icon(Icons.settings)),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(context),
    );
  }

  Widget _buildBody() {
    return Consumer<NotlarViewModel>(
      builder: (context, viewModel, child) {
        return ListView.builder(
          itemCount: viewModel.notlar.length,
          itemBuilder: (context, index) {
            return ChangeNotifierProvider.value(
              value: viewModel.notlar[index],
              child: _buildListTile(index),
            );
          },
        );
      },
    );
  }

  Widget _buildListTile(index) {
    final ayarlarVM = context.read<AyarlarViewModel>();
    return Consumer<NotModel>(
      builder: (context, viewModel, child) {
        return ListTile(
          title: Text(
            viewModel.baslik,
            style: TextStyle(
              fontSize: ayarlarVM.yaziBoyutu,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            viewModel.icerik,
            style: TextStyle(fontSize: ayarlarVM.yaziBoyutu),
          ),
        );
      },
    );
  }

  Widget _buildFloatingActionButton(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {
        _buildFloartinActionButtonItem(context);
      },
      child: Icon(Icons.add),
    );
  }

  void _buildFloartinActionButtonItem(BuildContext context) async {
    TextEditingController baslikController = TextEditingController();
    TextEditingController icerikController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Not Giriniz"),

          content: Column(
            mainAxisSize: MainAxisSize
                .min, // Ekranı kaplamasın, sadece içerik kadar büyüsün
            children: [
              TextField(
                controller: baslikController,
                decoration: InputDecoration(labelText: "Not Başlığı Giriniz"),
              ),
              TextField(
                controller: icerikController,
                decoration: InputDecoration(labelText: "Not İçeriğini Giriniz"),
                maxLines: 3,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text("İptal"),
            ),
            ElevatedButton(
              onPressed: () {
                if (baslikController.text.isNotEmpty &&
                    icerikController.text.isNotEmpty) {
                  NotModel notModel = NotModel(
                    DateTime.now().microsecondsSinceEpoch,
                    baslikController.text,
                    icerikController.text,
                    "Kişisel",
                  );
                  context.read<NotlarViewModel>().notEkle(notModel);
                  Navigator.pop(context);
                }
              },
              child: Text("Kaydet"),
            ),
          ],
        );
      },
    );
  }
}

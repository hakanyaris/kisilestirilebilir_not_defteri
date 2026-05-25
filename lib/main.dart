import 'package:flutter/material.dart';
import 'package:kisilestirilebilir_not_defteri/view/birinci_sayfa.dart';
import 'package:kisilestirilebilir_not_defteri/view_model/ayarlar_view_model.dart';
import 'package:kisilestirilebilir_not_defteri/view_model/notlar_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(AnaUygulama());
}

class AnaUygulama extends StatelessWidget {
  const AnaUygulama({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (BuildContext context) {
            return AyarlarViewModel();
          },
        ),
        ChangeNotifierProvider(
          create: (BuildContext context) {
            return NotlarViewModel();
          },
        ),
      ],
      child: Consumer<AyarlarViewModel>(
        builder: (context, viewModel, child) => MaterialApp(
          title:"Kişileştirilebilir Not Defteri",
          debugShowCheckedModeBanner: false,
          theme: viewModel.karanlikMod ? ThemeData.dark(): ThemeData.light(),
          home: BirinciSayfa(),
        ),
      ),
    );
  }
}

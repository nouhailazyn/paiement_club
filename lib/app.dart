import 'package:material_ui/material_ui.dart';
import 'core/theme.dart';
import 'presentation/controllers/app_controller.dart';
import 'presentation/pages/calculateur_page.dart';

class MyApp extends StatelessWidget {
  const MyApp(this.c, {super.key});
  final AppController c;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: c,
      builder: (_, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: theme(Brightness.light),
        darkTheme: theme(Brightness.dark),
        themeMode: c.sombre ? ThemeMode.dark : ThemeMode.light,
        builder: (_, child) => Directionality(
          textDirection:
              c.langue == 'ar' ? TextDirection.rtl : TextDirection.ltr,
          child: child!,
        ),
        home: CalculateurPage(c),
      ),
    );
  }
}

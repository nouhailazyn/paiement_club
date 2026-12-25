import 'package:material_ui/material_ui.dart';
import 'app.dart';
import 'data/club_repository_impl.dart';
import 'presentation/controllers/app_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(AppController(ClubRepositoryImpl())..charger()));
}

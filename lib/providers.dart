import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'view_models/login_view_model.dart';
import 'view_models/home_view_model.dart';

class AppProviders {
  static List<SingleChildWidget> get providers => [
        ChangeNotifierProvider(create: (_) => LoginViewModel()),
        ChangeNotifierProvider(create: (_) => HomeViewModel()),
      ];
}

import 'package:get/get.dart';

import '../models/note_model.dart';
import '../views/auth/login_view.dart';
import '../views/auth/signup_view.dart';
import '../views/about_view.dart';
import '../views/home_view.dart';
import '../views/note_editor_view.dart';
import '../views/settings_view.dart';
import '../views/splash_view.dart';
import '../views/trash_view.dart';

abstract class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const noteEditor = '/note-editor';
  static const trash = '/trash';
  static const settings = '/settings';
  static const about = '/about';

  static final pages = <GetPage<dynamic>>[
    GetPage(name: splash, page: () => const SplashView()),
    GetPage(name: login, page: () => const LoginView()),
    GetPage(name: signup, page: () => const SignupView()),
    GetPage(name: home, page: () => const HomeView()),
    GetPage(
      name: noteEditor,
      page: () {
        final arguments = Get.arguments;
        return NoteEditorView(note: arguments is NoteModel ? arguments : null);
      },
    ),
    GetPage(name: trash, page: () => const TrashView()),
    GetPage(name: settings, page: () => const SettingsView()),
    GetPage(name: about, page: () => const AboutView()),
  ];
}

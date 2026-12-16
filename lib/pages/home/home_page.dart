import 'package:material_ui/material_ui.dart';
import 'package:namer_app/app.settings.dart';
import 'package:namer_app/pages/home/home_desktop_layout.dart';
import 'package:namer_app/pages/home/home_mobile_layout.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth >= AppSettings.desktopBreakpoint) {
            return const HomeDesktopLayout();
          }
          return const HomeMobileLayout();
        },
      ),
    );
  }
}

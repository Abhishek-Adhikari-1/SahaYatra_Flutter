import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/widgets/app_loading.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppLoading(
              strokeWidth: 5,
            ),

            SizedBox(height: AppSpacing.xl),

            Text("Getting things ready..."),
          ],
        ),
      ),
    );
  }
}

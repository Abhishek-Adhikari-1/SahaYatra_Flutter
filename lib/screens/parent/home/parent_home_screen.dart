import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/router/app_route.dart';
import 'package:sahayatra/core/theme/app_icons.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/screens/parent/home/_widgets/child_info_card.dart';
import 'package:sahayatra/screens/parent/home/_widgets/parent_home_header.dart';

class ParentHomeScreen extends StatelessWidget {
  const ParentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = Color.alphaBlend(
      scheme.primary.withValues(alpha: 0.03),
      scheme.surface,
    );

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        titleSpacing: AppSpacing.page,
        title: const Image(
          image: AppAssets.logoLongImage,
          width: 144,
          semanticLabel: 'SahaYatra',
        ),

        backgroundColor: background,

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.page),
            child: _NotificationButton(
              count: 2,
              onPressed: () => context.goNamed(AppRoute.parentAlerts.name),
            ),
          ),
        ],
      ),

      body: const SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.page,
          ),
          child: Column(
            children: [
              ParentHomeHeader(firstName: 'Abhishek'),

              SizedBox(height: AppSpacing.lg),

              ChildInfoCard(
                name: 'Bishrut Dhwoju',
                grade: 7,
                section: 'A',
                school: 'Sunrise Academy',
              ),

              SizedBox(height: AppSpacing.lg),
            ],
          ),
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count, required this.onPressed});

  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: count > 0 ? 'Notifications, $count unread' : 'Notifications',
      onPressed: onPressed,
      icon: Badge.count(
        count: count,
        isLabelVisible: count > 0,
        child: AppIcons.notification,
      ),
    );
  }
}

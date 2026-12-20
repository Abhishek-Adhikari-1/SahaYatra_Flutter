import 'package:iconsax_latest/iconsax_latest.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sahayatra/core/theme/app_tokens.dart';
import 'package:sahayatra/core/widgets/app_button.dart';
import 'package:sahayatra/core/widgets/app_onboarding_bottom_bar.dart';
import 'package:sahayatra/core/widgets/app_onboarding_card.dart';
import 'package:sahayatra/core/widgets/app_page_indicator.dart';

class _OnboardingSlide {
  const _OnboardingSlide({
    required this.icon,
    required this.badge,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final IconData badge;
  final String title;
  final String body;
}

const _slides = <_OnboardingSlide>[
  _OnboardingSlide(
    icon: Iconsax.mapStyle3,
    badge: Iconsax.busStyle1,
    title: "See the bus live",
    body: "Follow your child's bus on the map with an accurate ETA to your pickup point.",
  ),

  _OnboardingSlide(
    icon: Iconsax.notification2Style2,
    badge: Iconsax.tickCircle,
    title: "Know before it arrives",
    body: "Get alerts when the bus is approaching, has arrived, your child boarded and reached school.",
  ),

  _OnboardingSlide(
    icon: Iconsax.securityStyle3,
    badge: Iconsax.padlockStyle5,
    title: "Private by design",
    body: "You only see your own child's bus, and only while the trip is running.",
  ),
];

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onCompleted,
  });

  final VoidCallback onCompleted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _pageController = PageController();
  int _currentPage = 0;

  bool get _isLast => _currentPage == _slides.length - 1;

  void _goNext() {
    if (_isLast) {
      widget.onCompleted();
      return;
    }

    _pageController.nextPage(
      duration: AppDurations.onboarding,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onCompleted,
                child: const Text("Skip"),
              ),
            ),

            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (value) => setState(() => _currentPage = value),
                itemBuilder: (_, index) {
                  return _SlideContent(slide: _slides[index]);
                },
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            AppPageIndicator(
              currentPage: _currentPage,
              pageCount: _slides.length,
            ),

            AppBottomBar(
              child: SizedBox(
                width: double.infinity,
                child: AppButton(
                  labelText: _isLast ? "Get started" : "Next",
                  onPressed: _goNext,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SlideContent extends StatelessWidget {
  const _SlideContent({required this.slide});

  final _OnboardingSlide slide;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cardSize = MediaQuery.sizeOf(context).width < 360 ? 180.0 : 220.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.page),
      child: Column(
        children: [
          Expanded(
            flex: 6,
            child: Center(
              child: AppOnboardingCard(
                icon: slide.icon,
                badge: slide.badge,
                size: cardSize,
              ),
            ),
          ),

          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: colors.onSurface,
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                Text(
                  slide.body,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

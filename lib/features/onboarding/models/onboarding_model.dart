import 'package:quran_app_abbas/core/sources/assets_manager.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String? subtitle;

  const OnboardingModel({
    required this.image,
    required this.title,
    this.subtitle,
  });

  static const List<OnboardingModel> onboardingList = [
    OnboardingModel(
      image: ImageAssets.onboarding1,
      title: "Welcome To Islmi App",
      subtitle: null,
    ),
    OnboardingModel(
      image: ImageAssets.onboarding2,
      title: "Welcome To Islami",
      subtitle: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingModel(
      image: ImageAssets.onboarding3,
      title: "Reading the Quran",
      subtitle: "Read, and your Lord is the Most Generous",
    ),
    OnboardingModel(
      image: ImageAssets.onboarding4,
      title: "Bearish",
      subtitle: "Praise the name of your Lord, the Most High",
    ),
    OnboardingModel(
      image: ImageAssets.onboarding5,
      title: "Holy Quran Radio",
      subtitle: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
}

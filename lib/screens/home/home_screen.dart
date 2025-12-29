import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:house_rent_app_ui/constants.dart';
import 'package:house_rent_app_ui/screens/home/best_offer.dart';
import 'package:house_rent_app_ui/screens/home/category.dart';
import 'package:house_rent_app_ui/screens/home/toprecommend.dart';
import 'package:house_rent_app_ui/widget/bottom_nav_bar.dart';
import 'package:house_rent_app_ui/widget/search_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      bottomNavigationBar: const BottomNavBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 20), // لتجنب تداخل مع الـ BottomNavBar
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                profileAndMenu(),
                const SizedBox(height: 10),
                introductionText(),
                const SizedBox(height: 10),
                const MySearchBar(),
                const SizedBox(height: 10),
                const Category(),
                const SizedBox(height: 20),
                const TopRecommended(),
                const SizedBox(height: 20),
                const BestOffer(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget introductionText() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Hello Raihan!",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black45,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            "Find your sweet Home",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: titleTextColor,
              fontSize: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget profileAndMenu() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset("assets/icons/menu.svg"),
          const CircleAvatar(
            backgroundImage: AssetImage("assets/images/profile.png"),
          ),
        ],
      ),
    );
  }
}

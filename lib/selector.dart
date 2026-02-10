import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:jawara/auto_size_text.dart';
import 'package:jawara/components/selector_item.dart';
import 'package:jawara/home_page.dart';
import 'package:jawara/l10n/app_localizations.dart';

class RegionItem {
  final String image;
  final String name;

  const RegionItem({required this.image, required this.name});
}

class LanguageSelector extends StatefulWidget {
  const LanguageSelector({super.key});

  @override
  State<LanguageSelector> createState() => _LanguageSelectorState();
}

class _LanguageSelectorState extends State<LanguageSelector> {
  int selectedIndex = 0;

  final List<RegionItem> items = const [
    RegionItem(image: 'assets/EastJava.png', name: 'East Java'),
    RegionItem(image: 'assets/CentralJava.png', name: 'Central Java'),
    RegionItem(image: 'assets/WestJava.png', name: 'West Java'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Theme.of(context).textTheme.titleSmallText(
              AppLocalizations.of(context)!.pickYourJava,
              maxLines: 2,
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          CarouselSlider.builder(
            itemCount: items.length,
            options: CarouselOptions(
              aspectRatio: 0.8,
              enlargeCenterPage: true,
              onPageChanged: (index, _) {
                setState(() {
                  selectedIndex = index;
                });
              },
              enableInfiniteScroll: false,
            ),
            itemBuilder: (context, index, _) {
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const MainScreen()),
                  );
                },
                child: SelectorItem(
                  imagePath: items[index].image,
                  name: items[index].name,
                  isSelected: index == selectedIndex,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

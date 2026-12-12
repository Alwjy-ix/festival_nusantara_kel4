import 'package:flutter/material.dart';
import 'package:festival_nusantara_kel4/data/festival_data.dart';
import 'package:festival_nusantara_kel4/widgets/festival_card.dart';

/// Layar utama katalog festival dalam tata letak grid 2 kolom.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Festival Nusantara')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
        ),
        padding: const EdgeInsets.all(8),
        itemCount: festivalList.length,
        itemBuilder: (context, index) {
          final festival = festivalList[index];
          return FestivalCard(festival: festival);
        },
      ),
    );
  }
}

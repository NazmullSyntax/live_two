import 'package:flutter/material.dart';
import 'package:deshexplorer/data/mock_data.dart';
import 'package:deshexplorer/features/place/place_widgets.dart';

class ExplorePage extends StatelessWidget {
  const ExplorePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Explore Bangladesh'),
          backgroundColor: Colors.transparent,
          bottom: const TabBar(tabs: [Tab(text: 'Divisions'), Tab(text: 'Transport')]),
        ),
        body: TabBarView(
          children: [
            GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.8, crossAxisSpacing: 12, mainAxisSpacing: 12),
              itemCount: MockData.divisions.length,
              itemBuilder: (context, index) => DivisionCard(division: MockData.divisions[index]),
            ),
            ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: MockData.transportOptions.length,
              itemBuilder: (context, index) => TransportCard(transport: MockData.transportOptions[index]),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../services/preferences_service.dart';
import '../widgets/stock_filter_sheet.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int performance = 5;
  String period = 'Year';

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final savedPerformance = await PreferencesService.getPerformance();

    final savedPeriod = await PreferencesService.getPeriod();

    setState(() {
      performance = savedPerformance;
      period = savedPeriod;
    });
  }

  void openFilterSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StockFilterSheet(
          initialPerformance: performance,
          initialPeriod: period,
          onApply: (newPerformance, newPeriod) {
            setState(() {
              performance = newPerformance;
              period = newPeriod;
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(title: const Text('Stocks'), centerTitle: true),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Stock Performance',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Performance: $performance%',
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    'Time Period: $period',
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: openFilterSheet,
                    child: const Text('Open Filters'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

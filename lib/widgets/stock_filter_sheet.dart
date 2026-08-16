import 'package:flutter/material.dart';
import '../services/preferences_service.dart';

class StockFilterSheet extends StatefulWidget {
  final int initialPerformance;
  final String initialPeriod;
  final Function(int, String) onApply;

  const StockFilterSheet({
    super.key,
    required this.initialPerformance,
    required this.initialPeriod,
    required this.onApply,
  });

  @override
  State<StockFilterSheet> createState() => _StockFilterSheetState();
}

class _StockFilterSheetState extends State<StockFilterSheet> {
  late int performance;
  late String period;

  bool increasing = true;

  @override
  void initState() {
    super.initState();

    performance = widget.initialPerformance;
    period = widget.initialPeriod;
  }

  void increase() {
    setState(() {
      performance += 5;
      increasing = true;
    });
  }

  void decrease() {
    if (performance > 5) {
      setState(() {
        performance -= 5;
        increasing = false;
      });
    }
  }

  void reset() {
    setState(() {
      performance = 5;
      period = 'Year';
      increasing = true;
    });
  }

  Future<void> apply() async {
    await PreferencesService.saveData(performance, period);

    widget.onApply(performance, period);

    if (mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 12, left: 20, right: 20, bottom: 20),

      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(height: 35),

          const Text(
            'Stock Performance',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          // + and -
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _circleButton(icon: Icons.remove, onPressed: decrease),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),

                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(25),
                ),

                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      increasing ? Icons.arrow_upward : Icons.arrow_downward,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      '$performance% or Higher',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              _circleButton(icon: Icons.add, onPressed: increase),
            ],
          ),

          const SizedBox(height: 25),

          Divider(color: Colors.grey.shade200),

          const SizedBox(height: 20),

          const Text(
            'Time Period',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _periodButton('Wk'),
              _periodButton('30D'),
              _periodButton('90D'),
              _periodButton('Year'),
            ],
          ),

          const SizedBox(height: 20),

          Divider(color: Colors.grey.shade200),

          TextButton(
            onPressed: reset,
            child: const Text(
              'Reset',
              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          SizedBox(
            width: double.infinity,
            height: 50,

            child: ElevatedButton(
              onPressed: apply,

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),

              child: const Text(
                'Apply',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,

      borderRadius: BorderRadius.circular(30),

      child: Container(
        width: 60,
        height: 45,

        decoration: BoxDecoration(
          color: Colors.grey.shade100,
          shape: BoxShape.circle,
        ),

        child: Icon(icon),
      ),
    );
  }

  Widget _periodButton(String value) {
    final bool selected = period == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          period = value;
        });
      },

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),

        decoration: BoxDecoration(
          color: selected ? Colors.white : Colors.grey.shade100,

          borderRadius: BorderRadius.circular(20),

          border: selected
              ? Border.all(color: Colors.deepPurple, width: 2)
              : null,
        ),

        child: Text(
          value,

          style: TextStyle(
            fontWeight: FontWeight.bold,

            color: selected ? Colors.black : Colors.grey.shade700,
          ),
        ),
      ),
    );
  }
}

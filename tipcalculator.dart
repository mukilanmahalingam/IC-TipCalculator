import 'dart:ui';
import 'package:flutter/material.dart';

void main() {
  runApp(const TipCalculatorApp());
}

class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TipCalculator(),
    );
  }
}

class TipCalculator extends StatefulWidget {
  const TipCalculator({super.key});

  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {
  double bill = 0;
  double tipPercent = 10;
  int people = 1;

  final TextEditingController controller = TextEditingController();

  double get tip => bill * tipPercent / 100;

  double get total => bill + tip;

  double get perPerson => total / people;

  void reset() {
    setState(() {
      bill = 0;
      tipPercent = 10;
      people = 1;
      controller.clear();
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF190B35), Color(0xFF54258C), Color(0xFF8E44AD)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),

                child: Column(
                  children: [
                    const Icon(
                      Icons.calculate_rounded,
                      color: Colors.white,
                      size: 45,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Tip Calculator',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      'Split bills. Share happiness.',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),

                    const SizedBox(height: 30),

                    // Glass Card
                    ClipRRect(
                      borderRadius: BorderRadius.circular(28),

                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),

                        child: Container(
                          padding: const EdgeInsets.all(22),

                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.13),
                            borderRadius: BorderRadius.circular(28),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.25),
                            ),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              const Text(
                                'Bill Amount',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 12),

                              TextField(
                                controller: controller,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),

                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                ),

                                decoration: InputDecoration(
                                  prefixText: '₹ ',
                                  prefixStyle: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                  ),
                                  hintText: 'Enter bill amount',
                                  hintStyle: const TextStyle(
                                    color: Colors.white54,
                                  ),
                                  filled: true,
                                  fillColor: Colors.white.withOpacity(0.12),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    borderSide: BorderSide.none,
                                  ),
                                ),

                                onChanged: (value) {
                                  setState(() {
                                    bill = double.tryParse(value) ?? 0;
                                  });
                                },
                              ),

                              const SizedBox(height: 25),

                              // Tip Slider
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Tip Percentage',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),

                                  Text(
                                    '${tipPercent.round()}%',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),

                              Slider(
                                value: tipPercent,
                                min: 0,
                                max: 30,
                                divisions: 30,
                                activeColor: Colors.white,
                                inactiveColor: Colors.white24,

                                onChanged: (value) {
                                  setState(() {
                                    tipPercent = value;
                                  });
                                },
                              ),

                              const SizedBox(height: 15),

                              // People Counter
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,

                                children: [
                                  const Text(
                                    'Number of People',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                    ),
                                  ),

                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            if (people > 1) {
                                              people--;
                                            }
                                          });
                                        },
                                        icon: const Icon(
                                          Icons.remove_circle,
                                          color: Colors.white,
                                        ),
                                      ),

                                      Text(
                                        '$people',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      IconButton(
                                        onPressed: () {
                                          setState(() {
                                            people++;
                                          });
                                        },
                                        icon: const Icon(
                                          Icons.add_circle,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              const Divider(color: Colors.white30, height: 35),

                              // Results
                              resultRow('Tip Amount', tip),
                              resultRow('Total Bill', total),

                              const SizedBox(height: 20),

                              // Per Person Result
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(20),

                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.18),
                                  borderRadius: BorderRadius.circular(20),
                                ),

                                child: Column(
                                  children: [
                                    const Text(
                                      'TOTAL PER PERSON',
                                      style: TextStyle(
                                        color: Colors.white70,
                                        letterSpacing: 2,
                                        fontSize: 12,
                                      ),
                                    ),

                                    const SizedBox(height: 10),

                                    Text(
                                      '₹ ${perPerson.toStringAsFixed(2)}',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 20),

                              // Reset Button
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  onPressed: reset,
                                  icon: const Icon(Icons.refresh),
                                  label: const Text('Reset Calculator'),

                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    foregroundColor: const Color(0xFF54258C),
                                    padding: const EdgeInsets.all(16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'Made with 💜 using Flutter',
                      style: TextStyle(color: Colors.white70, fontSize: 13),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget resultRow(String title, double amount) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),

          Text(
            '₹ ${amount.toStringAsFixed(2)}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

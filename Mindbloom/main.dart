import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MindBloom());
}

class MindBloom extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MindBloom 🌸',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purpleAccent),
        useMaterial3: true,
        fontFamily: 'Poppins',
      ),
      home: BloomHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BloomHome extends StatefulWidget {
  @override
  State<BloomHome> createState() => _BloomHomeState();
}

class _BloomHomeState extends State<BloomHome> {
  final List<String> microTasks = [
    "Close your eyes and take 3 deep breaths 🌬️",
    "Smile right now — it’s contagious 😊",
    "Stretch your shoulders and relax 🌈",
    "Think of one thing you’re grateful for 🌻",
    "Slowly count from 1 to 10 🧘",
    "Look away from the screen for 30 seconds 👀",
  ];

  final List<String> quotes = [
    "“Peace comes from within.” – Buddha",
    "“Breathe. You are alive.” – Thich Nhat Hanh",
    "“Do small things with great love.” – Mother Teresa",
    "“The mind is everything. What you think, you become.”",
    "“Be kind to yourself; you are doing your best.”",
  ];

  String? currentTask;
  String? currentQuote;
  final player = AudioPlayer();

  void bloom() async {
    final rand = Random();
    setState(() {
      currentTask = microTasks[rand.nextInt(microTasks.length)];
      currentQuote = quotes[rand.nextInt(quotes.length)];
    });
    await player.play(AssetSource('sounds/chime.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                "🌸 MindBloom",
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOut,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple.shade100,
                      blurRadius: 10,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Text(
                      currentTask ?? "Tap Bloom to begin your mindful moment 🌼",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.black87,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 15),
                    if (currentQuote != null)
                      Text(
                        currentQuote!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          fontStyle: FontStyle.italic,
                          color: Colors.purple.shade700,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: bloom,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purpleAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25)),
                ),
                child: const Text(
                  "🌼 Bloom",
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

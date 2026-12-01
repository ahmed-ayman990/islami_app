import 'package:flutter/material.dart';
import 'package:quran_app_abbas/features/main_layout/tabs/sebha/widget/sebha_display.dart';

class Sebha extends StatefulWidget {
  const Sebha({super.key});

  @override
  State<Sebha> createState() => _SebhaState();
}

class _SebhaState extends State<Sebha> {
  int total = 0;
  int counter = 0;
  int index = 0;
  List<String> zeker = ["سبحان الله", "الحمد لله", "الله اكبر"];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    double circleRadius = size.width * 0.35;
    double headHeight = size.width * 0.16;
    double beadHeight = size.width * 0.085;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/sebha_bg.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Image.asset("assets/images/islami_logo.png"),
              const SizedBox(height: 10),
              const Text(
                "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 34,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Center(
                  child: SebhaDisplay(
                    circleRadius: circleRadius,
                    size: size,
                    index: index,
                    counter: counter,
                    total: total,
                    onTap: () {
                      setState(() {
                        counter++;
                        total++;
                        if (counter == 33) {
                          counter = 0;
                          index = (index + 1) % zeker.length;
                        }
                      });
                    },
                    beadHeight: beadHeight,
                    headHeight: headHeight,
                    zekrList: zeker,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

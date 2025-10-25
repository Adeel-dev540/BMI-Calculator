import 'package:bmi_calculator/Backend/backend.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'UI/intro_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => Age(),),
        ChangeNotifierProvider(create: (context) => Weight(),),
        ChangeNotifierProvider(create: (context)=>Height()),
        ChangeNotifierProvider(create: (context)=>Calculate()),
        ChangeNotifierProvider(create: (context)=>Gender()),
      ],
      child: const BMICalculator(),
    ),
  );
}

class BMICalculator extends StatelessWidget {
  const BMICalculator({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: intro_page(),
    );
  }
}



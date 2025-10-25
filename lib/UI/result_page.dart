import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Backend/backend.dart';

class result_page extends StatelessWidget {
  @override
  Widget build(BuildContext context) {


    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Text("BMI RESULT"),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),

        body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("BMI Results", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    context.watch<Calculate>().bmi.floor().toString(),
                    style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold, color: Color(0xFF5ED3A9)),
                  ),
                  Text(
                    "." + (context.read<Calculate>().bmi % 1).toStringAsFixed(2).substring(2),
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Color(0xFF5ED3A9)),
                  )
                ],
              ),

              SizedBox(height: 20),
              Text(context.watch<Calculate>().resultText, style: TextStyle(color:Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
              SizedBox(height: 35),

              Text(
                "Underweight: BMI less than 18.5\n"
                    "Normal weight: BMI 18.5 to 24.9\n"
                    "Overweight: BMI 25 to 29.9\n"
                    "Obesity: 30 to 40",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

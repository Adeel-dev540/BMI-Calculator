import 'package:bmi_calculator/UI/main_page.dart';
import 'package:flutter/material.dart';

class intro_page extends StatelessWidget {
  const intro_page({super.key});

  @override
  Widget build(BuildContext context) {
    final ScreenWidth = MediaQuery.of(context).size.width;
    double HorizontalPadding = ScreenWidth>600? 20:80;
    double ContentWidth = ScreenWidth<600? double.infinity:ScreenWidth<1100? 700 : 800;
    return Scaffold(
      backgroundColor: Colors.white,
      body:SingleChildScrollView(
          child: Center(
            child: Container(
              width: ContentWidth,
              padding: EdgeInsets.symmetric(horizontal: HorizontalPadding, vertical: 120),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0BAB64), Color(0xFF3BB78F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(130),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text("BMI Calculator",style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),),
                  ),
                  SizedBox(height: 12,),
                  Center(
                    child: Text("Track your Health easily",style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                      color: Colors.white,
                    ),),
                  ),
                  SizedBox(height: 100,),
                  Center(child: Icon(Icons.fitness_center,size: 120, color: Colors.white,)),
                  SizedBox(height: 100,),
                  Center(
                    child: ElevatedButton(onPressed: (){
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => main_page()),
                      );
                    },
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 60,vertical: 20),
                          foregroundColor: Colors.white,
                          backgroundColor: Colors.white10,
                        ),
                        child:Text("GET START",style: TextStyle(
                          fontSize: 18,
                        ),

                            ) ),
                  )

                ],

            ),
                    ),
          ),
      ),
    );
  }
}

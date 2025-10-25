import 'package:bmi_calculator/UI/result_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Backend/backend.dart';

class main_page extends StatelessWidget {
  const main_page({super.key});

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
        title: Text("Calculate BMI "),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(top: 100, left: 20, right: 20),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Age",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        Text(
                          context.watch<Age>().age.toString(),
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0BAB64),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: Color(0xFF5ED3A9),
                              child: IconButton(
                                onPressed: () {
                                  context.read<Age>().Increment();
                                  context.read<Calculate>().calculate(
                                    context.read<Weight>().weight,
                                    context.read<Height>().height,
                                  );
                                },
                                icon: Icon(Icons.add, color: Colors.white),
                              ),
                            ),
                            SizedBox(width: 10),
                            CircleAvatar(
                              backgroundColor: Color(0xFF5ED3A9),
                              child: IconButton(
                                onPressed: () {
                                  context.read<Age>().Decrement();
                                  context.read<Calculate>().calculate(
                                    context.read<Weight>().weight,
                                    context.read<Height>().height,
                                  );
                                },
                                icon: Icon(Icons.remove, color: Colors.white),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  SizedBox(width: 30),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          "Weight (KG)",
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w300),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 5),
                        Text(
                          context.watch<Weight>().weight.toString(),
                          style: TextStyle(
                            fontSize: 35,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF0BAB64),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              backgroundColor: Color(0xFF5ED3A9),
                              child: IconButton(
                                onPressed: () {
                                  context.read<Weight>().Increment();
                                  context.read<Calculate>().calculate(
                                    context.read<Weight>().weight,
                                    context.read<Height>().height,
                                  );
                                },
                                icon: Icon(Icons.add, color: Colors.white),
                              ),
                            ),
                            SizedBox(width: 10),
                            CircleAvatar(
                              backgroundColor: Color(0xFF5ED3A9),
                              child: IconButton(
                                onPressed: () {
                                  context.read<Weight>().Decrement();
                                  context.read<Calculate>().calculate(
                                    context.read<Weight>().weight,
                                    context.read<Height>().height,
                                  );
                                },
                                icon: Icon(Icons.remove, color: Colors.white),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 40),
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    Text(
                      "Height (CM)",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 10),
                    Text(
                      context.watch<Height>().height.toString(),
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0BAB64),
                      ),
                    ),
                    Slider(
                      value: context.watch<Height>().height.toDouble(),
                      min: 50,
                      max: 300,
                      activeColor: Color(0xFF5ED3A9),
                      onChanged: (newValue) {
                        context.read<Height>().setHeight(newValue.toInt());
                        context.read<Calculate>().calculate(
                          context.read<Weight>().weight,
                          context.read<Height>().height,
                        );
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("50 cm"),
                        Text("300 cm"),
                      ],
                    )
                  ],
                ),
              ),
              SizedBox(height: 40,),
              Column(
                children: [
                  Text(
                    "Gender",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                  SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Row(
                        children: [
                          Radio(
                            value: "Male",
                            activeColor: Color(0xFF0BAB64),

                            groupValue: context.watch<Gender>().selectedGender,
                            onChanged: (value) {
                              context.read<Gender>().setGender(value!);
                            },
                          ),
                          Text("Male",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                        ],
                      ),
                      SizedBox(width: 20),
                      Row(
                        children: [
                          Radio(
                            value: "Female",
                            activeColor: Color(0xFF0BAB64),
                            groupValue: context.watch<Gender>().selectedGender,
                            onChanged: (value) {
                              context.read<Gender>().setGender(value!);
                            },
                          ),
                          Text("Female",style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 50,),
              Center(
                child: ElevatedButton(onPressed: (){
                  context.read<Calculate>().calculate(
                    context.read<Weight>().weight,
                    context.read<Height>().height,
                  );
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>result_page()));
                },
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 60,vertical: 20),
                      foregroundColor: Colors.white,
                      backgroundColor: Color(0xFF0BAB64),
                    ),
                    child:Text("Calculate BMI",style: TextStyle(
                      fontSize: 20,
                    ),

                    ) ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';


class BMI_Calculator extends StatefulWidget {
  const BMI_Calculator({super.key});

  @override
  State<BMI_Calculator> createState() => _BMI_CalculatorState();
}

class _BMI_CalculatorState extends State<BMI_Calculator> {
  TextEditingController agecontrller = TextEditingController();
  TextEditingController feetcontrller = TextEditingController();
  TextEditingController inchcontrller = TextEditingController();
  TextEditingController weightcontrller = TextEditingController();
  late  double finalBmilresult=16;

  @override
  Widget build(BuildContext context) {
    return SafeArea(

      child: Scaffold(
        backgroundColor: Colors.grey.shade300,
        appBar: AppBar(
          title: Text("BMI_CALCULATOR", style: TextStyle(
              color: Colors.black, fontSize: 25, fontWeight: FontWeight.bold),),
          backgroundColor: Colors.lightBlueAccent,
          centerTitle: true,
          actions: [
            Icon(Icons.calculate_outlined, size: 40,)
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 20,),
                TextFormField(
                  controller: agecontrller,
                  decoration: InputDecoration(
                      hintText: "Age",
                      hintStyle: TextStyle(fontSize: 30),
                      labelText: "Enter Your Age",
                      labelStyle: TextStyle(fontSize: 20),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: feetcontrller,
                  decoration: InputDecoration(
                      hintText: "Feet",
                      hintStyle: TextStyle(fontSize: 30),
                      labelText: "Enter Your Feet",
                      labelStyle: TextStyle(fontSize: 20),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: inchcontrller,
                  decoration: InputDecoration(
                      hintText: "Inch",
                      hintStyle: TextStyle(fontSize: 30),
                      labelText: "Enter Your Inch",
                      labelStyle: TextStyle(fontSize: 20),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),
                TextFormField(
                  controller: weightcontrller,
                  decoration: InputDecoration(
                      hintText: "Weght",
                      hintStyle: TextStyle(fontSize: 30),
                      labelText: "Enter Your Weight",
                      labelStyle: TextStyle(fontSize: 20),
                      border: OutlineInputBorder()
                  ),
                ),
                SizedBox(height: 20,),

                Row(
                  children: [
                    ElevatedButton(onPressed: (){
                    agecontrller.clear();
                    feetcontrller.clear();
                    inchcontrller.clear();
                    weightcontrller.clear();
                  }, child: Text('Clear',style: TextStyle(color: Colors.brown),)),

                    ElevatedButton(onPressed: () {
                    BmiCalculator();
                  },
                      child: Text(
                        "calculate", style: TextStyle(color: Colors.lightBlue),)),],
                ),

                SizedBox(height: 20,),
                Text("Your BMI",style: TextStyle(color: Colors.deepPurple,fontSize: 20),),
                Text(finalBmilresult.toString(),style: TextStyle(color: Colors.brown,fontSize: 20),),
            
            SizedBox(
              height: 250,
              width: 300,
              child: SfRadialGauge(
                title: GaugeTitle(
                  text: 'BMI Meter',
                  textStyle: const TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
                ),
                axes: <RadialAxis>[
                  RadialAxis(
                    minimum: 16,
                    maximum: 41,
                    ranges: <GaugeRange>[
                      GaugeRange(
                        startValue: 16,
                        endValue: 21,
                        color: Colors.green,
                        startWidth: 10,
                        endWidth: 10,
                      ),
                      GaugeRange(
                        startValue: 21,
                        endValue: 25,
                        color: Colors.orange,
                        startWidth: 10,
                        endWidth: 10,
                      ),
                      GaugeRange(
                        startValue: 25,
                        endValue: 30,
                        color: Colors.red,
                        startWidth: 10,
                        endWidth: 10,
                      ),
                      GaugeRange(
                        startValue: 30,
                        endValue: 41,
                        color: Colors.brown,
                        startWidth: 10,
                        endWidth: 10,
                      ),
                    ],
                    pointers: <GaugePointer>[NeedlePointer(value: finalBmilresult)],
                    annotations: <GaugeAnnotation>[
                      GaugeAnnotation(
                        widget: Container(
                          child:  Text(
                            '${finalBmilresult.toString()}',
                            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                          ),
                        ),
                        angle: 90,
                        positionFactor: 0.5,
                      ),
                    ],
                  ),
                ],
              ),
            ),
                Image.network("https://goodbmi.com/wp-content/uploads/2024/01/BMI-Classification_GoodBMI.com_.png")
                  
                  
              ],
            ),
          ),
        ),
      ),
    );
  }


  BmiCalculator()
  {
    double feet = double.tryParse(feetcontrller.text) ?? 0;
    double inch = double.tryParse(inchcontrller.text) ?? 0;
    double weight = double.tryParse(weightcontrller.text) ?? 0;

    double result =(feet*12+inch) * 0.0254;     /// Hight related calculation meter
    
    ///BMI Law
      finalBmilresult =weight/(result*result);
     setState(() {

     });
  }


}

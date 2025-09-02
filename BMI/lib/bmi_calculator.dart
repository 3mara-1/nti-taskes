import 'package:flutter/material.dart';
import 'package:learn/custom_slider.dart';
import 'package:learn/gender.dart';

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});

  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
    int weight = 65;
  int age = 26;
  int height = 50;
  double bmi = 0;
  String bmiCategory = '';
  var gender=Gender();

  
Widget _buildBMIScaleSimple() {
  return Column(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
       Row(
        children: [
          // Position "Normal" label at approximately 35% from left
          SizedBox(width: MediaQuery.of(context).size.width * 0.1),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF78B060),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Text(
              'Normal',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      SizedBox(height: 8),
      // BMI Scale Bar with segments overlay
      // Container(
        
      //   decoration: BoxDecoration(
          
      //     gradient: const LinearGradient(
      //       colors: [
      //         Color(0xFF87CEEB), // Light blue
      //         Color(0xFF32CD32), // Green  
      //         Color(0xFFFFD700), // Yellow
      //         Color(0xFFFF6347), // Red
      //       ],
      //       stops: [0.0, 0.24, 0.49, 1.0],
      //     ),
      //   ),
        // child:
         Row(
          spacing: 3,
          children: List.generate(30, (index) => Expanded(   
              child: Container(height:20,
                // margin: EdgeInsets.only(right: index < 49 ? 5 : 0),
                decoration: BoxDecoration(
               color: () {
            if (index <= 7) {
              return const Color(0xFF84CDEE); // Light blue
            } else if (index <= 16) {
              return const Color(0xFF78B060); // Green
            } else if (index <=22) {
              return const Color(0xFFFFD700); // Yellow
            } else if (index <= 30) {
              return const Color(0xFFFF6347); // Red
            } else {
              return const Color(0xFF000000); // Default color (e.g., Black)
            }
          }(),
            
        
                  
                  borderRadius: BorderRadius.circular(5),
                  border: const Border(
                    // right: BorderSide(color: Colors.white, width: 2),
                    // left: BorderSide(color: Colors.white, width: 2),
                  ),
                ),
              ),
            ),
          )),
        SizedBox(height: 9,),
      Divider(
  color: Colors.grey, // لون الخط
  height: 25, // المسافة الرأسية التي يشغلها الخط
  thickness: 2, // سماكة الخط
  indent: 2, // المسافة من اليسار
  endIndent: 2, // المسافة من اليمين
)
      
      // Normal label
      
     
    ],
  );
}

 String _getBMIDescription() {
  if (bmi < 18.5) {
    return 'You are underweight. Consider consulting with a healthcare provider.';
  } else if (bmi >= 18.5 && bmi < 25) {
    return 'You have a normal body weight. Keep up the good work!';
  } else if (bmi >= 25 && bmi < 30) {
    return 'You are overweight. Consider a balanced diet and regular exercise.';
  } else {
    return 'You are obese. It\'s recommended to consult with a healthcare provider.';
  }
}

Color _getBMIColor() {
  if (bmi < 18.5) {
    return const Color(0xFF60A5FA); // Blue for underweight
  } else if (bmi >= 18.5 && bmi < 25) {
    return const Color(0xFF10B981); // Green for normal
  } else if (bmi >= 25 && bmi < 30) {
    return const Color(0xFFFBBF24); // Yellow for overweight
  } else {
    return const Color(0xFFF87171); // Red for obese
  }
}

double _getBMIIndicatorPosition() {
  // Calculate position based on BMI value (0-40 range mapped to 0-100%)
  double position = ((bmi.clamp(10, 40) - 10) / 30) * 100;
  return position.clamp(0, 95); // Keep within bounds
}

String _getHealthyWeightRange() {
  double heightInMeters = height / 100;
  double minWeight = 18.5 * heightInMeters * heightInMeters;
  double maxWeight = 24.9 * heightInMeters * heightInMeters;
  return '${minWeight.toStringAsFixed(1)} kg - ${maxWeight.toStringAsFixed(1)} kg';
}

void calculateBMI() {
  double heightInMeters = height / 100; // Fix: use division instead of integer division
  bmi = weight / (heightInMeters * heightInMeters);
  
  if (bmi < 18.5) {
    bmiCategory = 'Underweight';
  } else if (bmi >= 18.5 && bmi < 25) {
    bmiCategory = 'Normal';
  } else if (bmi >= 25 && bmi < 30) {
    bmiCategory = 'Overweight';
  } else {
    bmiCategory = 'Obese';
  }
  
  _showBMIResult();
}

void _showBMIResult() {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        backgroundColor: Color(0xFFF0F8EC),
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        ),
        contentPadding: EdgeInsets.zero,
        content: SizedBox(
          width: 370,
          height: 437,
          child: Padding(
            padding: const EdgeInsets.all(22.0),
            child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                        const Text(
                          'Your BMI:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                      
                        Text(
                          bmi.toStringAsFixed(1), // Dynamic BMI value
                          style: TextStyle(
                            fontSize: 64,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF519234), // Dynamic color based on BMI
                          ),
                        ),
                        
                        // Text(
                        //   bmiCategory, // Dynamic category
                        //   style: TextStyle(
                        //     fontSize: 14,
                        //     fontWeight: FontWeight.w600,
                        //     color: _getBMIColor(),
                        //   ),
                        // ),
                       
                        // BMI Scale
                        _buildBMIScaleSimple(),
                      
                    
                  
                  
                  
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${weight.toInt()} kg', // Dynamic weight
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF519234),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Weight',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xFFACACAC),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  '${height.toInt()} cm', // Dynamic height
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF519234),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Height',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:  Color(0xFFACACAC),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  age.toString(), // Dynamic age
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF519234),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Age',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:  Color(0xFFACACAC),
                                  ),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Mail', // Dynamic gender
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF519234),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                const Text(
                                  'Gender',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color:  Color(0xFFACACAC),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                       
                        // Healthy Weight Range
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            const Text(
                              'Healthy weight for the height:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF0A1207),
                              ),
                            ),
                           
                            Text(
                              _getHealthyWeightRange(), // Dynamic healthy weight range
                              style: const TextStyle(
                                fontSize: 16,
                                color: Color(0xFF519234),
                              ),
                            ),
                          ],
                        ),
                        
                      
                        SizedBox(
                          width: double.infinity,
                          height: 70,
                          child: ElevatedButton(
                            onPressed: () => Navigator.of(context).pop(),
                            style: ElevatedButton.styleFrom(
                              backgroundColor:Color(0xff65B741), // Dynamic button color
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                            ),
                            child: const Text(
                              'Close',
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                
              ),
      );
    },
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        // backgroundColor: Colors.amber,
        centerTitle: true,
        title: RichText(
          text: TextSpan(
            children: <TextSpan>[
              TextSpan(
                text: 'BMI',
                style: TextStyle(
                  color: Color(0xffFFB534),
                  fontWeight: FontWeight.w600,
                  fontSize: 32,
                ),
              ),
              TextSpan(
                text: ' Calculator',
                style: TextStyle(
                  color: Color(0xff65B741),
                  fontWeight: FontWeight.w600,
                  fontSize: 32,
                ),
              ),
            ],
          ),
        ),
      ),
      body: Center(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "Please Modify the values",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
              ),
              
              
              
              // Weight and Age Row
              Row(
                // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                // crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: _buildValueCard(
                      title: 'Weight (kg)',
                      value: weight,
                      onDecrease: () => setState(() => weight = weight > 1 ? weight - 1 : 1),
                      onIncrease: () => setState(() => weight = weight < 300 ? weight + 1 : 300),
                    ),
                  ),
                  
                  
                  Expanded(
                   
                    child: _buildValueCard(
                      title: 'Age',
                      value: age,
                      onDecrease: () => setState(() => age = age > 1 ? age - 1 : 1),
                      onIncrease: () => setState(() => age = age < 120 ? age + 1 : 120),
                    ),
                  ),
                ],
              ),
              
              
              
              // Height Card
              _buildHeightCard(),
              
              
              
              // Calculate Button
              SizedBox(
              height: 200,
              width: 370,
              child: Center(
                child: ElevatedButton(
                  onPressed: calculateBMI,
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(350, 70),
                    backgroundColor: Color(0xff65B741), 
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ), 
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        25,
                      ), 
                    ),
                    elevation: 5, 
                  ),
                  child: Text(
                    'Calculate',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      color: Color(0xffffffff),
                    ),
                  ),
                ),
              ),
            ),
            ],
          ),
        ),
      
    );
  }

  Widget _buildValueCard({
    required String title,
    required int value,
    required VoidCallback onDecrease,
    required VoidCallback onIncrease,
  }) {
    return Card(
      margin: EdgeInsets.all(15),
      elevation: 8,
          color: Color(0xffFBF6EE),
         shape: RoundedRectangleBorder(
               borderRadius: BorderRadius.circular(25),),
      child: SizedBox(
        width: 170,
        height: 184,
       child:  Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Color(0xffACACAC),
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
           
            Text(
              value.toString(),
              style: TextStyle(
                color: Color(0xffCE922A),
                fontSize: 48,
                fontWeight: FontWeight.w700,
              ),
            ),
           
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildCircularButton(
                  icon: Icons.remove,
                  onPressed: onDecrease,
                ),
                _buildCircularButton(
                  icon: Icons.add,
                  onPressed: onIncrease,
                ),
              ],
            ),
          ],
        ),
      )
    
    );
  }

 Widget _buildHeightCard() {
  return Card(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(25),
    ),
    elevation: 8,
    color: Color(0xffFBF6EE),
    child: SizedBox(
      width: 370,
      height: 205,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Text(
            'Height (cm)',
            style: TextStyle(
              color: Color(0xffACACAC),
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          
          Text(
            height.toString(),
            style: TextStyle(
              color: Color(0xffCE922A),
              fontSize: 48,
              fontWeight: FontWeight.w700,
            ),
          ),
          
          // هنا تم استبدال SliderTheme بالـ CustomSlider الجديد
          CustomSlider(
            initialValue: (height - 100) / 100, // تحويل القيمة لنسبة مئوية
            onChanged: (newValue) {
              setState(() {
                height = (newValue * 300+30 ).round(); // تحويل النسبة لقيمة
              });
            },
          ),
        ],
      ),
    ),
  );
}

  Widget _buildCircularButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Color(0xffffffff),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Color(0xffCE922A),
          size: 35,
          weight:900,
          
        ),
      ),
    );
  }
}
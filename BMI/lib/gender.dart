import 'package:flutter/material.dart';
import 'package:learn/bmi_calculator.dart';

class Gender extends StatefulWidget {
  const Gender({super.key});

  String get selectedGender => selectedGender;



  @override
  State<Gender> createState() => _GenderState();
}

class _GenderState extends State<Gender> {
 String ?gender;
static String? selectedGender;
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
              "Please choose your gende",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  gender = 'mail';
                  selectedGender = gender;
                });
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: BorderSide(
                  color:selectedGender=='mail'?Color(0xFF519234):Colors.transparent,
                     width: 3,
          ),
                  
                ),
                elevation: 10,
                color: Color(0xffF0F8EC),
                child: SizedBox(
                  height: 180,
                  width: 370,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Mail',
                          style: TextStyle(
                            fontSize: 32,
                            color: Color(0xff519234),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Image.asset(
                          'assets/image/mail.png',
                          height: 130,
                          width: 160,
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
             onTap: () {
                setState(() {
                  gender = 'femail';
                  selectedGender = gender;
                });
              },
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                  side: BorderSide(
                 
                  color:selectedGender=='femail'?Color(0xFFCE922A):Colors.transparent,
                   width: 3,
          ),
          ),
                elevation: 10,
                color: Color(0xffFBF6EE),
                child: SizedBox(
                  height: 180,
                  width: 370,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(
                          'Femail',
                          style: TextStyle(
                            fontSize: 32,
                            color: Color(0xffCE922A),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Image.asset(
                          'assets/image/femail.png',
                          height: 160,
                          width: 150,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 200,
              width: 370,
              child: Center(
                child: ElevatedButton(
                  onPressed: () {
                // يمكنك هنا إضافة تحقق إذا تم اختيار الجنس
                if (selectedGender != null) {
                  // الانتقال إلى الصفحة الجديدة
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BMICalculator()),
                  );
                } else {
                  // رسالة تنبيه للمستخدم لاختيار الجنس
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('يرجى اختيار الجنس أولاً')),
                  );
                }
              },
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
                    'Continue',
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
}


import 'package:flutter/material.dart';

class CustomSlider extends StatefulWidget {
  final double initialValue;
  final ValueChanged<double> onChanged;

  CustomSlider({
    required this.initialValue,
    required this.onChanged,
  });

  @override
  _CustomSliderState createState() => _CustomSliderState();
}

class _CustomSliderState extends State<CustomSlider> {
  late double _currentValue;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.initialValue;
  }

  void _onPanUpdate(DragUpdateDetails details, double width) {
    double newValue = (_currentValue + (details.delta.dx / width)).clamp(-0.05,0.75);
    setState(() {
      _currentValue = newValue;
    });
    widget.onChanged(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 300,
      // padding: EdgeInsets.symmetric(horizontal: 20),
      // decoration: BoxDecoration(
        
      //   borderRadius: BorderRadius.circular(10),
      // ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double sliderWidth = 350;
          final double indicatorPosition = _currentValue * sliderWidth;

          return GestureDetector(
            onPanUpdate: (details) => _onPanUpdate(details, sliderWidth),
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: Size(sliderWidth, 50),
                  painter: SliderMarksPainter(sliderValue: _currentValue)), // Pass the current value                ),
                Positioned(
                  left: indicatorPosition,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.translate(
                        offset: Offset(0, -20),
                        child: Icon(
                          Icons.arrow_drop_down,
                          color: Color(0xffCE922A),
                          size: 40,
                        ),
                      ),
                      // Container(
                      //   width: 2,
                      //   height: 25,
                      //   decoration: BoxDecoration(
                      //     color: Color(0xffCE922A),
                      //     borderRadius: BorderRadius.circular(1),
                      //   ),
                      // ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
// Place this code in the same file as CustomSlide



class SliderMarksPainter extends CustomPainter {
  final double sliderValue;

  SliderMarksPainter({required this.sliderValue});

  @override
  void paint(Canvas canvas, Size size) {
    final defaultPaint = Paint()
      ..color = Colors.grey.shade400
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.0;

    final activePaint = Paint()
      ..color = Color(0xffCE922A) // Color of your indicator
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3.0;

    const int totalMarks = 26;
    final double markSpacing = size.width / (totalMarks - 1);
    final double bottomY = size.height;

    for (int i = 0; i < totalMarks; i++) {
      final double x = i * markSpacing;
      final bool isMajorMark = i % 5 == 0;
      final double markHeight = isMajorMark ? 25 :15;
      final double startY = bottomY;
      final double endY = bottomY - markHeight;

      Paint currentPaint = defaultPaint;

      // Calculate the normalized position of the current mark (0.0 to 1.0)
      final double markNormalizedPosition = i / (totalMarks +8);

      // If it's a major mark and the slider has passed it
      if (isMajorMark && sliderValue >= markNormalizedPosition) {
        currentPaint = activePaint;
      }

      canvas.drawLine(
        Offset(x, startY),
        Offset(x, endY),
        currentPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant SliderMarksPainter oldDelegate) {
    return oldDelegate.sliderValue != sliderValue;
  }
}
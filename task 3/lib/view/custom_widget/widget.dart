
import 'package:flutter/material.dart';
import 'package:learn4/model/model.dart';

class Product extends StatelessWidget {
  const Product({super.key, required this.model});
  final Model model;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(5.0),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color(0x0fff9f9f),
                ),

                width: 130,
                height: 150,

                child: Image.network(model.thumbnail, fit: BoxFit.cover),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 15,

                children: [
                  SizedBox(
                    width: 130,
                    child: Text(
                      model.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,

                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff313131),
                      ),
                    ),
                  ),

                  // SizedBox(height: 10),
                  Text(
                    model.category,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

                  // SizedBox(height: 20),
                  Row(
                    spacing: 45,
                    // mainAxisAlignment: MainAxisAlignment.spaceEvenly,s
                    // crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "\$${model.price.toString()}",
                        style: TextStyle(
                          fontSize: 15,
                          color: Color(0xff7b7b7b),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(
                        width: 55,
                        height: 25,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xff433d60),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),

                            padding: EdgeInsets.all(0),
                          ),
                          child: Text(
                            "Buy",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

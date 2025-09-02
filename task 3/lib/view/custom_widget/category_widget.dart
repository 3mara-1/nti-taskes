import 'package:flutter/material.dart';
import 'package:learn4/model/model.dart';

class ProductDetailsPage extends StatefulWidget {
  final Model model;
  
  const ProductDetailsPage({super.key, required this.model});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  // int selectedColorIndex = 0;
  int quantity = 1;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:Color(0xffc9c9c9),

      body:Column(
        children: [
               Stack(
              children: [
                // Back button
                SafeArea(
                  child: Positioned(
                    top: 20,
                    left: 20,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                     
                        child: Icon(
                          Icons.arrow_back,
                          color: Color(0xFF2C2C2C),
                        
                      ),
                    ),
                  ),
                ),
                // Product Image
                Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        widget.model.thumbnail,
                        // fit: BoxFit.cover,
                        // width: double.infinity,
                        // height: double.infinity,
                        // errorBuilder: (context, error, stackTrace) {
                        //   return Container(
                        //     color: Color(0xFFFe9e7e8),
                        //     child: Icon(
                        //       Icons.image,
                        //       // size: 100,
                        //       color: Colors.red,
                        //     ),
                        //   );
                        // },
                      ),
                    ),
                  ),
                ),
              ],
            ),


          Container(
            height: MediaQuery.of(context).size.height * 0.5,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            
          
          
         child: Expanded(
            child: Container(
              padding: EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment:MainAxisAlignment.spaceEvenly,

                
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Title and Rating
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          widget.model.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2C2C2C),
                          ),
                        ),
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.orange.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              size: 16,
                              color: Colors.orange,
                            ),
                            SizedBox(width: 4),
                            Text(
                              widget.model.rating.toString(),
                              style: TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 10),
                  
                  // Description
                  Text(
                    widget.model.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF666666),
                      height: 1.5,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  
                  
                  SizedBox(height: 10),
                  
                
                  
                  
                  // Quantity
                  // Row(
                  //   children: [
                  //     Text(
                  //       'Quantity',
                  //       style: TextStyle(
                  //         fontSize: 16,
                  //         fontWeight: FontWeight.w600,
                  //         color: Color(0xFF2C2C2C),
                  //       ),
                  //     ),
                  //     SizedBox(width: 20),
                  //     Container(
                  //       decoration: BoxDecoration(
                  //         color: const Color.fromARGB(255, 198, 87, 87),
                  //         borderRadius: BorderRadius.circular(25),
                  //         border: Border.all(color: Color(0xFFE0E0E0)),
                  //       ),
                  //       child: Row(
                  //         children: [
                  //           IconButton(
                  //             onPressed: quantity > 1 ? () {
                  //               setState(() {
                  //                 quantity--;
                  //               });
                  //             } : null,
                  //             icon: Icon(Icons.remove, size: 18),
                  //             color: Color(0xFF666666),
                  //           ),
                  //           Container(
                  //             padding: EdgeInsets.symmetric(horizontal: 15),
                  //             child: Text(
                  //               quantity.toString(),
                  //               style: TextStyle(
                  //                 fontSize: 16,
                  //                 fontWeight: FontWeight.w600,
                  //               ),
                  //             ),
                  //           ),
                  //           IconButton(
                  //             onPressed: () {
                  //               setState(() {
                  //                 quantity++;
                  //               });
                  //             },
                  //             icon: Icon(Icons.add, size: 18),
                  //             color: Color(0xFF666666),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   ],
                  // ),
                  
                  // Spacer(),
                  
                  // Price and Buy Button
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Price',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF666666),
                            ),
                          ),
                          Text(
                            '\$ ${widget.model.price}',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2C2C2C),
                            ),
                          ),
                        ],
                      ),
                      
                      SizedBox(width: 30),
                      
                      Expanded(
                        child: Container(
                          height: 55,
                          child: ElevatedButton(
                            onPressed: () {
                              // Add to cart logic
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Added to cart!'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Buy',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          )
        ],
      )
    
    );
  }
}
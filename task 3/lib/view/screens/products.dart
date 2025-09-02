import 'package:flutter/material.dart';
import 'package:learn4/model/model.dart';
import 'package:learn4/repositories/api.dart';
import 'package:learn4/view/custom_widget/category_widget.dart';
import 'package:learn4/view/custom_widget/widget.dart';
// import 'package:learn4/view/screens/product_details.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xfffefefd), Color(0xffc3c2c2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),),
         child: Column(
            children: [
              // Header with categories
              // Products List
              Expanded(
                child: FutureBuilder<List<Model>>(
                  future: apiService.getAllData(),
                  builder: (context, snapshot) {
                    if (snapshot.hasData) {
                      return ListView.builder(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        itemCount: snapshot.data!.length,
                        itemBuilder: (context, index) {
                          var item = snapshot.data![index];
                          return InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ProductDetailsPage(model: item),
                                ),
                              );
                            },
                              child: Product(model: item
                            ),
                          );
                        },
                      );
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.error_outline, size: 48, color: Colors.grey),
                            SizedBox(height: 16),
                            Text('Error: ${snapshot.error}'),
                          ],
                        ),
                      );
                    }
                    return Center(child: CircularProgressIndicator());
                  },
                ),
              ),
            ],
          ),
       ),
    
    );
  }
}
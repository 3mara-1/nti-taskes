import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:resturant/view/screen/detailse.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<bool> favorites = [];

  Future<List<dynamic>> getAllPosts() async {
    var respons = await Dio().get('https://dummyjson.com/recipes');
    if (respons.statusCode != 200 || respons.data == null) {
      return [];
    }
    var data = respons.data["recipes"];
    return data;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 15,
        title: const Text(
          'Recipes',
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFF7B00),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: FutureBuilder(
          future: getAllPosts(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              List data = snapshot.data!;
              if (favorites.length != data.length) {
                favorites = List.generate(data.length, (index) => false);
              }
              return GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 19,
                  childAspectRatio: 1,
                ),
                itemCount: data.length,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => RecipeDetails(recipe: data[index]),
                        ),
                      );
                    },
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      margin: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Stack(
                        children: [
                          Image.network(
                            data[index]['image'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                          ),

                          // gradient تحت عشان النص يبان
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 100,
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                  colors: [Colors.black, Colors.transparent],
                                ),
                              ),
                            ),
                          ),

                          // النص
                          Positioned(
                            bottom: 12,
                            left: 20,
                            right: 20,
                            child: Text(
                              data[index]['name'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              softWrap: true,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),

                          // التقييم
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: const Color(
                                    0xFFFF7B00,
                                  ).withOpacity(0.3),
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Color(0xFFFF7B00),
                                    size: 16,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${data[index]['rating']?.toString() ?? '0'}',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // favorite icon
                          Positioned(
                            top: 12,
                            right: 12,
                            child: IconButton(
                              onPressed: () {
                                setState(() {
                                  favorites[index] = !favorites[index];
                                });
                              },
                              icon: Icon(
                                favorites[index]
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: const Color(0xFFFF7B00),
                                size: 30,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else if (snapshot.hasError) {
              return const Center(child: Text('Error fetching data'));
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
      backgroundColor: const Color(0xFFF5F5F5),
    );
  }
}

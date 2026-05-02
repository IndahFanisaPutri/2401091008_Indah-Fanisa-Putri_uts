import 'package:flutter/material.dart';
import '../services/api_service.dart';

class DetailPage extends StatelessWidget {
  final String idMeal;

  const DetailPage({
    super.key,
    required this.idMeal,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: FutureBuilder(
        future: ApiService.getMealDetail(idMeal),
        builder: (context, snapshot) {

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text("${snapshot.error}"),
            );
          }

          final meal = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                Image.network(
                  meal['strMealThumb'],
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      Text(
                        meal['strMeal'],
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                          "Kategori: ${meal['strCategory']}"),

                      Text(
                          "Asal: ${meal['strArea']}"),

                      const SizedBox(height: 20),

                      const Text(
                        "Instruksi",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Text(meal['strInstructions']),

                      const SizedBox(height: 20),

                      const Text(
                        "Bahan-bahan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Column(
                        children: List.generate(20, (i) {

                          String ingredient =
                              meal['strIngredient${i + 1}'] ?? '';

                          String measure =
                              meal['strMeasure${i + 1}'] ?? '';

                          // SKIP JIKA KOSONG
                          if (ingredient.trim().isEmpty) {
                            return const SizedBox();
                          }

                          return ListTile(
                            title: Text(ingredient),
                            subtitle: Text(measure),
                          );
                        }),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class MealListPage extends StatelessWidget {
  final String category;

  const MealListPage({
    super.key,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category),
      ),
      body: FutureBuilder(
        future: ApiService.getMealsByCategory(category),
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

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {

              return ListTile(
                leading: Image.network(
                  data[index]['strMealThumb'],
                  width: 60,
                ),
                title: Text(data[index]['strMeal']),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(
                        idMeal: data[index]['idMeal'],
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
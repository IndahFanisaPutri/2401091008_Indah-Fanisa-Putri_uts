import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() =>
      _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {

  List meals = [];
  bool isLoading = false;

  Future<void> search(String keyword) async {

    if (keyword.isEmpty) return;

    setState(() {
      isLoading = true;
    });

    meals = await ApiService.searchMeal(keyword);

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Meal"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            TextField(
              onSubmitted: search,
              decoration: InputDecoration(
                hintText: "Cari masakan...",
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            if (isLoading)
              const CircularProgressIndicator(),

            if (!isLoading)
              Expanded(
                child: meals.isEmpty
                    ? const Center(
                  child: Text(
                    "Maaf, masakan tidak ditemukan",
                  ),
                )
                    : ListView.builder(
                  itemCount: meals.length,
                  itemBuilder: (context, index) {

                    return Card(
                      child: ListTile(
                        leading: Image.network(
                          meals[index]
                          ['strMealThumb'],
                          width: 50,
                        ),
                        title: Text(
                          meals[index]['strMeal'],
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailPage(
                                    idMeal:
                                    meals[index]
                                    ['idMeal'],
                                  ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              )
          ],
        ),
      ),
    );
  }
}
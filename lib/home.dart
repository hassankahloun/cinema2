import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'films.dart';
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  final String url = "http://hassanelie.atwebpages.com/get_films.php";
  List<Film> films = [];
  bool isLoading = true;
  int selectedFilmIndex = 0;
  bool addPopcorn = false;
  bool addSoda = false;
  Future<void> fetchFilms() async {
  final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      setState(() {
        films = data.map((e) => Film.fromJson(e)).toList();
        isLoading = false;
      });
    } else {
      throw Exception("Failed to load movies");
    }
  }

  @override
  void initState() {
    super.initState();
    fetchFilms();
  }

  double getTotalPrice() {
    double total = films[selectedFilmIndex].price;
    if (addPopcorn) total += 5;
    if (addSoda) total += 3;
    return total;
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Cinema Booking"),
        backgroundColor: Colors.redAccent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Choose a Film:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            ...List.generate(films.length, (index) {
              return Column(
                children: [
                  RadioListTile(
                    title: Text(films[index].name),
                    subtitle: Text(
                      "\$${films[index].price.toStringAsFixed(2)}",
                    ),
                    value: index,
                    groupValue: selectedFilmIndex,
                    onChanged: (value) {
                      setState(() {
                        selectedFilmIndex = value!;
                      });
                    },
                  ),
                  Image.network(
                    films[index].image,
                    height: 150,
                    fit: BoxFit.contain,
                  ),
                ],
              );
            }), 
            const Divider(height: 40),
            const Text(
              "Snacks:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            CheckboxListTile(
              title: const Text("Add Popcorn (+\$5)"),
              value: addPopcorn,
              onChanged: (v) => setState(() => addPopcorn = v!),
            ),
            CheckboxListTile(
              title: const Text("Add Soda (+\$3)"),
              value: addSoda,
              onChanged: (v) => setState(() => addSoda = v!),
            ),

            Center(
              child: Text(
                "Total Price: \$${getTotalPrice().toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

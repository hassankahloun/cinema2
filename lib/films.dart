class Film {
  final String name;
  final double price;
  final String image;

  Film({
    required this.name,
    required this.price,
    required this.image,
  });

  factory Film.fromJson(Map<String, dynamic> json) {
    return Film(
      name: json['name'],
      price: double.parse(json['price'].toString()),
      image: json['image'],
    );
  }
}

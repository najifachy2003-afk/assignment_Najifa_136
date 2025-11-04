class House {
  int id;
  String name;
  double price;

  House(this.id, this.name, this.price);

  void display() {
    print('ID: $id, Name: $name, Price: \$${price}');
  }
}

void main() {
  List<House> houses = [
    House(1, 'Dream Villa', 250000),
    House(2, 'Ocean View', 350000),
    House(3, 'Mountain Retreat', 450000),
  ];

  for (var house in houses) {
    house.display();
  }
}

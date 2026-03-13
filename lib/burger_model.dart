class Burger {
  final String title;
  final String vendor;
  final String imagePath;
  final String rating;
  final String description;
  final double price;
  final String time;

  Burger({
    required this.title,
    required this.vendor,
    required this.imagePath,
    required this.rating,
    required this.description,
    required this.price,
    required this.time,
  });
}

final List<Burger> burgerList = [
  Burger(
    title: "Cheeseburger",
    vendor: "Wendy's Burger",
    imagePath: "assets/images/Burger.png",
    rating: "4.9",
    time: "26 mins",
    price: 8.24,
    description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
  ),
  Burger(
    title: "Hamburger",
    vendor: "Veggie Burger",
    imagePath: "assets/images/ham_veggie.png",
    rating: "4.8",
    time: "20 mins",
    price: 7.50,
    description: "A delicious plant-based patty with fresh garden toppings, melted cheese, and our signature sauce.",
  ),
  Burger(
    title: "Hamburger",
    vendor: "Chicken Burger",
    imagePath: "assets/images/ham_chicken.png",
    rating: "4.7",
    time: "15 mins",
    price: 6.99,
    description: "Crispy fried chicken fillet with spicy mayo, fresh lettuce, and toasted buns.",
  ),
  Burger(
    title: "Hamburger",
    vendor: "Fried Chicken",
    imagePath: "assets/images/fried_chicken.png",
    rating: "5.0",
    time: "30 mins",
    price: 12.00,
    description: "Double the beef, double the cheese, for the ultimate burger experience with special BBQ sauce.",
  ),
];

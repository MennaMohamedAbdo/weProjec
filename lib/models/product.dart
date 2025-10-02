class Product {
  String name ,img,WhyToUse,HowToUse,Warnings,ingredients,category;
  int id;
  bool isFav;
  Product({
    required this.id,

    required this.name,

    required this.img,
    required this.WhyToUse,
    required this.HowToUse,
    required this.Warnings ,
    required this.ingredients ,
    required this.category,
    this.isFav = false,
  });
}
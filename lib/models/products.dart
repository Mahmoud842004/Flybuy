class Products {
  final String id;
  final String name;
  final String type;
  final int ratingnumber;
  final int rating;
  final int price;
  final int discount;
  final int count;

  Products({
    this.id,
    this.name,
    this.type,
    this.ratingnumber,
    this.rating,
    this.price,
    this.discount,
    this.count,
  });

  double getrating() {
    if (rating == 0) {
      return 0;
    } else {
      final finalrating = rating / ratingnumber;
      return finalrating;
    }
  }

  num getprice() {
    if (discount == 0) {
      return price;
    } else {
      return price * (discount / price);
    }
  }
}

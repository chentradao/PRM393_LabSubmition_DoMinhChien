class Product{
  String _name;
  String description;
  int price;
  bool isFavourite;
  String imgURL;

  void set setFavourite(bool value) {
    isFavourite = value;
  }

  Product(this._name, this.description, this.price, this.isFavourite, this.imgURL);

  void copy(Product product){
    _name = product._name;
    description = product.description;
    price = product.price;
    isFavourite = product.isFavourite;
    imgURL = product.imgURL;
  }
  String get getName => _name;
  String get getDescription => description;
  int get getPrice => price;
  bool get getIsFavourite => isFavourite;
  String get getImgURL => imgURL;
}


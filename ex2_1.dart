class book {
  String? title;
  String? author;
  double? price;
  
  book(this.title,this.author,this.price);

  void display(){
    print("book is : ${title} ${author} ${price}");
  }
}
void main(){
  book b1 = book("manu", "united", 199);
  book b2= book("man", "city", 199);
  book b3 = book("Argen", "messi", 699);

  b1.display();
  b2.display();
  b3.display();
}
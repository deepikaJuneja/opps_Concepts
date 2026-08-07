class Laptop{
  String brand;
  double price;
  Laptop(this.brand,this.price);
  void display(){
    print("brand $brand, price $price");
  }

}
class Macbook extends Laptop{
  String id;
  Macbook(this.id): super("abc", 1);
 void display1(){
   print(id);
 }
}
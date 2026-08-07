
class VehicleInhert {
  String brand;
  String model;
  int year;
  VehicleInhert(this.brand, this.model, this.year);
  void displayInfo(){
    print("brand name $brand,model $model, year $year");

  }
  double calculate(int days){
    return days * 50 ;
  }
}
class Car extends VehicleInhert{
  int door;
  Car(this.door, String brand,String model,int year) : super(brand,model,year);
  double  displayDoor(int days){
    print("door $door");
    return super.calculate(days) + 20 *door;
  }
}
class Bike extends VehicleInhert{
  bool has_carrier;
  Bike(this.has_carrier, String brand,String model, int year) :super(brand,model,year);
  @override
void  displayInfo(){
    print(" has carrier ,$has_carrier ?true:false");
}
@override
  double calculate(int days){
    return super.calculate(days)+(has_carrier ? 10 * days : 0);
}
}
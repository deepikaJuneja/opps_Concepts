class Encaptulation {
  String _name;
  int _age;
  Encaptulation(this._name, this._age);

  String get name => _name;

   int get age => _age;
set name(String name){
  _name = name;
}
  void displayValue(){
    print("_name is $_name, _age is $_age");
  }

}
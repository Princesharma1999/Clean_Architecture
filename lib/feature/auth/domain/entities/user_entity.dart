class UserEntity {
  final String id;
  final String email;
  final String name;
  int? totalAmount;
  int? year;
  int? intrest;
  int? discount;

  UserEntity({required this.id, required this.email, required this.name});



  calculateInterst(){
    return totalAmount!*(intrest!*year!)/100;
  }

  afterDiscount(){
    return totalAmount!*(intrest!*year!)/100-discount!;
  }
}

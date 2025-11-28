class Employee {
  final int id;
  final String fullName;
  final String birthday;
  final String address;
  final String phoneNumber;

  Employee({
    required this.id,
    required this.fullName,
    required this.birthday,
    required this.address,
    required this.phoneNumber,
  });

  @override
  String toString() {
    return 'ID: $id, Name: $fullName, Birthday: $birthday, Address: $address, Phone: $phoneNumber';
  }
}

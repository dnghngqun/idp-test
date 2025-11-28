import 'dart:io';
import 'package:idp_test/services/employee_service.dart';
import 'package:idp_test/models/employee.dart';
import 'package:idp_test/data/employee_list.dart';

void displayMenu() {
  while (true) {
    print('\n========== Employee Management System ==========');
    print('1. Add new employee');
    print('2. Show all employees');
    print('3. Update employee');
    print('4. Get all employees (list)');
    print('5. Exit');
    print('================================================');

    stdout.write('Enter your choice (1-5): ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addNewEmployee();
        break;
      case '2':
        showAllEmployee();
        break;
      case '3':
        updateEmployee();
        break;
      case '4':
        getAllEmployee();
        break;
      case '5':
        print('\nThank you for using Employee Management System. Goodbye!');
        return;
      default:
        print('Invalid choice. Please enter a number between 1 and 5.');
    }
  }
}

void main() {
  print('Welcome to Employee Management System');
  addSampleData();
  displayMenu();
}

void addSampleData() {
  employees.add(Employee(
    id: 1,
    fullName: 'Nguyễn Văn A',
    birthday: '01/05/1990',
    address: '123 Đường Lê Lợi, TP HCM',
    phoneNumber: '0912345678',
  ));
  
  employees.add(Employee(
    id: 2,
    fullName: 'Trần Thị B',
    birthday: '15/08/1992',
    address: '456 Đường Trần Hưng Đạo, Hà Nội',
    phoneNumber: '0987654321',
  ));
  
  employees.add(Employee(
    id: 3,
    fullName: 'Lê Minh C',
    birthday: '22/03/1995',
    address: '789 Đường Nguyễn Huệ, Đà Nẵng',
    phoneNumber: '0933333333',
  ));
  
  employees.add(Employee(
    id: 4,
    fullName: 'Phạm Văn D',
    birthday: '10/11/1988',
    address: '321 Đường Hàng Bài, Hải Phòng',
    phoneNumber: '0944444444',
  ));
  
  employees.add(Employee(
    id: 5,
    fullName: 'Hoàng Thị E',
    birthday: '28/07/1993',
    address: '654 Đường Hòa Bình, Cần Thơ',
    phoneNumber: '0955555555',
  ));
}

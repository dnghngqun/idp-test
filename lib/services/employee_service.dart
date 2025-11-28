import 'package:idp_test/models/employee.dart';
import 'package:idp_test/data/employee_list.dart';
import 'package:idp_test/utils/input_helper.dart';

void addNewEmployee() {
  print('\n--- Add New Employee ---');

  int id = readInteger('Enter employee ID: ');

  if (employees.any((emp) => emp.id == id)) {
    print('Error: Employee with ID $id already exists!');
    return;
  }

  String fullName = readNonEmptyString('Enter full name: ');
  String birthday = readNonEmptyString('Enter birthday (DD/MM/YYYY): ');
  String address = readNonEmptyString('Enter address: ');
  String phoneNumber = readNonEmptyString('Enter phone number: ');

  Employee newEmployee = Employee(
    id: id,
    fullName: fullName,
    birthday: birthday,
    address: address,
    phoneNumber: phoneNumber,
  );

  employees.add(newEmployee);
  print('Employee added successfully!');
}

void getAllEmployee() {
  print('\n--- All Employees (Get List) ---');

  if (employees.isEmpty) {
    print('No employees found.');
    return;
  }

  for (int i = 0; i < employees.length; i++) {
    print('${i + 1}. ${employees[i]}');
  }
}

void updateEmployee() {
  print('\n--- Update Employee ---');

  if (employees.isEmpty) {
    print('No employees found.');
    return;
  }

  int id = readInteger('Enter employee ID to update: ');

  int index = employees.indexWhere((emp) => emp.id == id);

  if (index == -1) {
    print('Employee not found!');
    return;
  }

  Employee currentEmployee = employees[index];
  print('\nCurrent employee information:');
  print(currentEmployee);

  print('\nEnter new values (press Enter to keep current value):');

  String? newFullName = readOptionalString('Enter new full name (current: ${currentEmployee.fullName}): ');
  if (newFullName.isEmpty) {
    newFullName = currentEmployee.fullName;
  }

  String? newBirthday = readOptionalString('Enter new birthday (current: ${currentEmployee.birthday}): ');
  if (newBirthday.isEmpty) {
    newBirthday = currentEmployee.birthday;
  }

  String? newAddress = readOptionalString('Enter new address (current: ${currentEmployee.address}): ');
  if (newAddress.isEmpty) {
    newAddress = currentEmployee.address;
  }

  String? newPhoneNumber = readOptionalString('Enter new phone number (current: ${currentEmployee.phoneNumber}): ');
  if (newPhoneNumber.isEmpty) {
    newPhoneNumber = currentEmployee.phoneNumber;
  }

  Employee updatedEmployee = Employee(
    id: currentEmployee.id,
    fullName: newFullName,
    birthday: newBirthday,
    address: newAddress,
    phoneNumber: newPhoneNumber,
  );

  employees[index] = updatedEmployee;
  print('Employee updated successfully!');
}

void showAllEmployee() {
  print('\n--- All Employees ---');

  if (employees.isEmpty) {
    print('No employees found.');
    return;
  }

  for (int i = 0; i < employees.length; i++) {
    print('${i + 1}. ${employees[i]}');
  }
}

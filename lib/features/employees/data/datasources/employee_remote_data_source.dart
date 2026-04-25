import 'package:dio/dio.dart';
import '../../domain/employee.dart';

abstract class EmployeeRemoteDataSource {
  Future<List<Employee>> getEmployees({int page = 1});
}

class EmployeeRemoteDataSourceImpl implements EmployeeRemoteDataSource {
  final Dio dio;

  EmployeeRemoteDataSourceImpl({required this.dio});

  @override
  Future<List<Employee>> getEmployees({int page = 1}) async {
    try {
      final response = await dio.get(
        'https://jsonplaceholder.typicode.com/users',
      );

      if (response.statusCode == 200) {
        List<dynamic> data = response.data;
        return data
            .map(
              (json) => Employee(
                id: json['id'] as int?,
                firstName: (json['name'] as String?)?.split(' ').first ?? 'N/A',
                lastName: (json['name'] as String?)?.split(' ').last ?? 'N/A',
                email: json['email'] as String? ?? '',
                phone: json['phone'] as String? ?? '',
                role: 'Employee',
              ),
            )
            .toList();
      }
      throw Exception('Failed to fetch employees');
    } on DioException catch (e) {
      throw Exception('Network error: ${e.message}');
    }
  }
}

abstract class EmployeeLocalDataSource {
  Future<void> addEmployee(Employee employee);
  Future<void> updateEmployee(Employee employee);
  Future<void> deleteEmployee(int id);
  Future<List<Employee>> getAllEmployees();
}

class EmployeeLocalDataSourceImpl implements EmployeeLocalDataSource {
  final Map<int, Employee> _employees = {};
  int _nextId = 1;

  @override
  Future<void> addEmployee(Employee employee) async {
    final id = _nextId++;
    final newEmployee = employee.copyWith(id: id);
    _employees[id] = newEmployee;
  }

  @override
  Future<void> updateEmployee(Employee employee) async {
    if (employee.id != null && _employees.containsKey(employee.id)) {
      _employees[employee.id!] = employee;
    }
  }

  @override
  Future<void> deleteEmployee(int id) async {
    _employees.remove(id);
  }

  @override
  Future<List<Employee>> getAllEmployees() async {
    return _employees.values.toList();
  }
}

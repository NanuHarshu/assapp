import '../../domain/employee.dart';
import '../../domain/paginated_employees.dart';
import '../../domain/repositories/employee_repository.dart';

class GetEmployeesUseCase {
  final EmployeeRepository repository;

  GetEmployeesUseCase({required this.repository});

  Future<PaginatedEmployees> call({
    int page = 1,
    int pageSize = 5,
    String? searchQuery,
  }) async {
    return await repository.getEmployees(
      page: page,
      pageSize: pageSize,
      searchQuery: searchQuery,
    );
  }
}

class AddEmployeeUseCase {
  final EmployeeRepository repository;

  AddEmployeeUseCase({required this.repository});

  Future<void> call(Employee employee) async {
    return await repository.addEmployee(employee);
  }
}

class UpdateEmployeeUseCase {
  final EmployeeRepository repository;

  UpdateEmployeeUseCase({required this.repository});

  Future<void> call(Employee employee) async {
    return await repository.updateEmployee(employee);
  }
}

class DeleteEmployeeUseCase {
  final EmployeeRepository repository;

  DeleteEmployeeUseCase({required this.repository});

  Future<void> call(int id) async {
    return await repository.deleteEmployee(id);
  }
}

class SearchEmployeesUseCase {
  final EmployeeRepository repository;

  SearchEmployeesUseCase({required this.repository});

  Future<PaginatedEmployees> call(
    String query, {
    int page = 1,
    int pageSize = 5,
  }) async {
    return await repository.searchEmployees(
      query,
      page: page,
      pageSize: pageSize,
    );
  }
}

import '../employee.dart';
import '../paginated_employees.dart';

abstract class EmployeeRepository {
  Future<PaginatedEmployees> getEmployees({
    int page = 1,
    int pageSize = 5,
    String? searchQuery,
  });
  Future<void> addEmployee(Employee employee);
  Future<void> updateEmployee(Employee employee);
  Future<void> deleteEmployee(int id);
  Future<PaginatedEmployees> searchEmployees(
    String query, {
    int page = 1,
    int pageSize = 5,
  });
}

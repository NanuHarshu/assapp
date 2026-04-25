import 'dart:math';

import '../domain/employee.dart';
import '../domain/paginated_employees.dart';
import '../domain/repositories/employee_repository.dart';
import 'datasources/employee_remote_data_source.dart';

class EmployeeRepositoryImpl implements EmployeeRepository {
  final EmployeeRemoteDataSource remoteDataSource;
  final EmployeeLocalDataSource localDataSource;

  EmployeeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<PaginatedEmployees> getEmployees({
    int page = 1,
    int pageSize = 5,
    String? searchQuery,
  }) async {
    final query = searchQuery?.trim();
    final normalizedQuery =
        (query == null || query.isEmpty) ? null : query.toLowerCase();

    try {
      final remoteEmployees = await remoteDataSource.getEmployees(page: page);
      final localEmployees = await localDataSource.getAllEmployees();
      final mergedEmployees = _mergeEmployees(remoteEmployees, localEmployees);
      final filteredEmployees = _filterByQuery(mergedEmployees, normalizedQuery);

      return _buildPaginatedResult(
        filteredEmployees,
        page: page,
        pageSize: pageSize,
        searchQuery: normalizedQuery,
      );
    } catch (e) {
      // Fallback to local data if remote fails
      try {
        final localEmployees = await localDataSource.getAllEmployees();
        final filteredEmployees = _filterByQuery(localEmployees, normalizedQuery);

        return _buildPaginatedResult(
          filteredEmployees,
          page: page,
          pageSize: pageSize,
          searchQuery: normalizedQuery,
        );
      } catch (_) {
        rethrow;
      }
    }
  }

  @override
  Future<void> addEmployee(Employee employee) async {
    await localDataSource.addEmployee(employee);
  }

  @override
  Future<void> updateEmployee(Employee employee) async {
    await localDataSource.updateEmployee(employee);
  }

  @override
  Future<void> deleteEmployee(int id) async {
    await localDataSource.deleteEmployee(id);
  }

  @override
  Future<PaginatedEmployees> searchEmployees(
    String query, {
    int page = 1,
    int pageSize = 5,
  }) async {
    return getEmployees(page: page, pageSize: pageSize, searchQuery: query);
  }

  List<Employee> _mergeEmployees(
    List<Employee> remoteEmployees,
    List<Employee> localEmployees,
  ) {
    final combined = [...remoteEmployees, ...localEmployees];
    final seen = <String>{};

    return combined.where((employee) {
      final email = employee.email.toLowerCase();
      if (seen.contains(email)) {
        return false;
      }
      seen.add(email);
      return true;
    }).toList();
  }

  List<Employee> _filterByQuery(List<Employee> employees, String? query) {
    if (query == null || query.isEmpty) {
      return employees;
    }

    return employees.where((employee) {
      return employee.firstName.toLowerCase().contains(query) ||
          employee.lastName.toLowerCase().contains(query) ||
          employee.email.toLowerCase().contains(query);
    }).toList();
  }

  PaginatedEmployees _buildPaginatedResult(
    List<Employee> employees, {
    required int page,
    required int pageSize,
    String? searchQuery,
  }) {
    final safePageSize = pageSize <= 0 ? 5 : pageSize;
    final totalItems = employees.length;
    final totalPages = totalItems == 0 ? 1 : (totalItems / safePageSize).ceil();
    final safePage = page.clamp(1, totalPages);

    final startIndex = (safePage - 1) * safePageSize;
    final endIndex = min(startIndex + safePageSize, totalItems);

    final pageItems =
        totalItems == 0 ? <Employee>[] : employees.sublist(startIndex, endIndex);

    return PaginatedEmployees(
      items: pageItems,
      currentPage: safePage,
      totalPages: totalPages,
      pageSize: safePageSize,
      totalItems: totalItems,
      searchQuery: searchQuery,
    );
  }
}

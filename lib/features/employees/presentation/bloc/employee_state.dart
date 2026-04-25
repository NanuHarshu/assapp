import 'package:equatable/equatable.dart';
import '../../domain/employee.dart';

abstract class EmployeeState extends Equatable {
  const EmployeeState();
}

class EmployeeInitial extends EmployeeState {
  @override
  List<Object> get props => [];
}

class EmployeeLoading extends EmployeeState {
  @override
  List<Object> get props => [];
}

class EmployeeLoaded extends EmployeeState {
  final List<Employee> employees;
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int pageSize;
  final String? searchQuery;

  const EmployeeLoaded({
    required this.employees,
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalItems = 0,
    this.pageSize = 5,
    this.searchQuery,
  });

  bool get hasPreviousPage => currentPage > 1;
  bool get hasNextPage => currentPage < totalPages;

  @override
  List<Object?> get props => [
    employees,
    currentPage,
    totalPages,
    totalItems,
    pageSize,
    searchQuery,
  ];
}

class EmployeeError extends EmployeeState {
  final String message;

  const EmployeeError(this.message);

  @override
  List<Object> get props => [message];
}

class EmployeeAdded extends EmployeeState {
  final Employee employee;

  const EmployeeAdded(this.employee);

  @override
  List<Object> get props => [employee];
}

class EmployeeUpdated extends EmployeeState {
  final Employee employee;

  const EmployeeUpdated(this.employee);

  @override
  List<Object> get props => [employee];
}

class EmployeeDeleted extends EmployeeState {
  final int id;

  const EmployeeDeleted(this.id);

  @override
  List<Object> get props => [id];
}

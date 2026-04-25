import 'package:equatable/equatable.dart';
import '../../domain/employee.dart';

abstract class EmployeeEvent extends Equatable {
  const EmployeeEvent();
}

class FetchEmployeesEvent extends EmployeeEvent {
  final int page;
  final String? searchQuery;

  const FetchEmployeesEvent({this.page = 1, this.searchQuery});

  @override
  List<Object?> get props => [page, searchQuery];
}

class AddEmployeeEvent extends EmployeeEvent {
  final Employee employee;

  const AddEmployeeEvent(this.employee);

  @override
  List<Object> get props => [employee];
}

class UpdateEmployeeEvent extends EmployeeEvent {
  final Employee employee;

  const UpdateEmployeeEvent(this.employee);

  @override
  List<Object> get props => [employee];
}

class DeleteEmployeeEvent extends EmployeeEvent {
  final int id;

  const DeleteEmployeeEvent(this.id);

  @override
  List<Object> get props => [id];
}

class SearchEmployeesEvent extends EmployeeEvent {
  final String query;

  const SearchEmployeesEvent(this.query);

  @override
  List<Object> get props => [query];
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:baseapp/core/service_locator.dart';
import '../../domain/usecases/employee_usecases.dart';
import 'employee_event.dart';
import 'employee_state.dart';

class EmployeeBloc extends Bloc<EmployeeEvent, EmployeeState> {
  late GetEmployeesUseCase getEmployeesUseCase;
  late AddEmployeeUseCase addEmployeeUseCase;
  late UpdateEmployeeUseCase updateEmployeeUseCase;
  late DeleteEmployeeUseCase deleteEmployeeUseCase;
  late SearchEmployeesUseCase searchEmployeesUseCase;

  static const int _defaultPageSize = 5;

  EmployeeBloc() : super(EmployeeInitial()) {
    // Get use cases from service locator
    getEmployeesUseCase = ServiceLocator.getEmployeesUseCase;
    addEmployeeUseCase = ServiceLocator.addEmployeeUseCase;
    updateEmployeeUseCase = ServiceLocator.updateEmployeeUseCase;
    deleteEmployeeUseCase = ServiceLocator.deleteEmployeeUseCase;
    searchEmployeesUseCase = ServiceLocator.searchEmployeesUseCase;

    // Event handlers
    on<FetchEmployeesEvent>((event, emit) async {
      emit(EmployeeLoading());
      try {
        final paginatedEmployees = await getEmployeesUseCase(
          page: event.page,
          pageSize: _defaultPageSize,
          searchQuery: event.searchQuery,
        );
        emit(
          EmployeeLoaded(
            employees: paginatedEmployees.items,
            currentPage: paginatedEmployees.currentPage,
            totalPages: paginatedEmployees.totalPages,
            totalItems: paginatedEmployees.totalItems,
            pageSize: paginatedEmployees.pageSize,
            searchQuery: paginatedEmployees.searchQuery,
          ),
        );
      } catch (e) {
        emit(EmployeeError('Failed to load employees: ${e.toString()}'));
      }
    });

    on<AddEmployeeEvent>((event, emit) async {
      try {
        final loadedState = state is EmployeeLoaded
            ? state as EmployeeLoaded
            : null;
        await addEmployeeUseCase(event.employee);
        emit(EmployeeAdded(event.employee));

        add(
          FetchEmployeesEvent(
            page: loadedState?.currentPage ?? 1,
            searchQuery: loadedState?.searchQuery,
          ),
        );
      } catch (e) {
        emit(EmployeeError('Failed to add employee: ${e.toString()}'));
      }
    });

    on<UpdateEmployeeEvent>((event, emit) async {
      try {
        final loadedState = state is EmployeeLoaded
            ? state as EmployeeLoaded
            : null;
        await updateEmployeeUseCase(event.employee);
        emit(EmployeeUpdated(event.employee));

        add(
          FetchEmployeesEvent(
            page: loadedState?.currentPage ?? 1,
            searchQuery: loadedState?.searchQuery,
          ),
        );
      } catch (e) {
        emit(EmployeeError('Failed to update employee: ${e.toString()}'));
      }
    });

    on<DeleteEmployeeEvent>((event, emit) async {
      try {
        final loadedState = state is EmployeeLoaded
            ? state as EmployeeLoaded
            : null;
        await deleteEmployeeUseCase(event.id);
        emit(EmployeeDeleted(event.id));

        add(
          FetchEmployeesEvent(
            page: loadedState?.currentPage ?? 1,
            searchQuery: loadedState?.searchQuery,
          ),
        );
      } catch (e) {
        emit(EmployeeError('Failed to delete employee: ${e.toString()}'));
      }
    });

    on<SearchEmployeesEvent>((event, emit) async {
      emit(EmployeeLoading());
      try {
        final filtered = await searchEmployeesUseCase(
          event.query,
          page: 1,
          pageSize: _defaultPageSize,
        );
        emit(
          EmployeeLoaded(
            employees: filtered.items,
            currentPage: filtered.currentPage,
            totalPages: filtered.totalPages,
            totalItems: filtered.totalItems,
            pageSize: filtered.pageSize,
            searchQuery: filtered.searchQuery,
          ),
        );
      } catch (e) {
        emit(EmployeeError('Search failed: ${e.toString()}'));
      }
    });
  }
}

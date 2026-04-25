import 'package:dio/dio.dart';
import 'package:hive/hive.dart';

import '../features/auth/data/auth_repository_impl.dart';
import '../features/auth/data/datasources/auth_remote_data_source.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/usecases/auth_usecases.dart';

import '../features/employees/data/employee_repository_impl.dart';
import '../features/employees/data/datasources/employee_remote_data_source.dart';
import '../features/employees/domain/repositories/employee_repository.dart';
import '../features/employees/domain/usecases/employee_usecases.dart';

/// Service Locator / Dependency Injection setup
class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() {
    return _instance;
  }

  ServiceLocator._internal();

  static void setup() {
    _setupAuth();
    _setupEmployee();
  }

  static void _setupAuth() {
    // External dependencies
    final dio = Dio(BaseOptions(baseUrl: "https://reqres.in/api"));
    final hiveBox = Hive.box('session');

    // Data sources
    final remoteDataSource = AuthRemoteDataSourceImpl(dio: dio);
    final localDataSource = AuthLocalDataSourceImpl();

    // Repository
    final authRepository = AuthRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
      hiveBox: hiveBox,
    );

    // Use cases
    _authRepository = authRepository;
    _loginUseCase = LoginUseCase(repository: authRepository);
    _signupUseCase = SignupUseCase(repository: authRepository);
    _logoutUseCase = LogoutUseCase(repository: authRepository);
    _getStoredTokenUseCase = GetStoredTokenUseCase(repository: authRepository);
  }

  static void _setupEmployee() {
    // External dependencies
    final dio = Dio();

    // Data sources
    final remoteDataSource = EmployeeRemoteDataSourceImpl(dio: dio);
    final localDataSource = EmployeeLocalDataSourceImpl();

    // Repository
    final employeeRepository = EmployeeRepositoryImpl(
      remoteDataSource: remoteDataSource,
      localDataSource: localDataSource,
    );

    // Use cases
    _employeeRepository = employeeRepository;
    _getEmployeesUseCase = GetEmployeesUseCase(repository: employeeRepository);
    _addEmployeeUseCase = AddEmployeeUseCase(repository: employeeRepository);
    _updateEmployeeUseCase = UpdateEmployeeUseCase(
      repository: employeeRepository,
    );
    _deleteEmployeeUseCase = DeleteEmployeeUseCase(
      repository: employeeRepository,
    );
    _searchEmployeesUseCase = SearchEmployeesUseCase(
      repository: employeeRepository,
    );
  }

  // Auth dependencies
  static late AuthRepository _authRepository;
  static late LoginUseCase _loginUseCase;
  static late SignupUseCase _signupUseCase;
  static late LogoutUseCase _logoutUseCase;
  static late GetStoredTokenUseCase _getStoredTokenUseCase;

  static AuthRepository get authRepository => _authRepository;
  static LoginUseCase get loginUseCase => _loginUseCase;
  static SignupUseCase get signupUseCase => _signupUseCase;
  static LogoutUseCase get logoutUseCase => _logoutUseCase;
  static GetStoredTokenUseCase get getStoredTokenUseCase =>
      _getStoredTokenUseCase;

  // Employee dependencies
  static late EmployeeRepository _employeeRepository;
  static late GetEmployeesUseCase _getEmployeesUseCase;
  static late AddEmployeeUseCase _addEmployeeUseCase;
  static late UpdateEmployeeUseCase _updateEmployeeUseCase;
  static late DeleteEmployeeUseCase _deleteEmployeeUseCase;
  static late SearchEmployeesUseCase _searchEmployeesUseCase;

  static EmployeeRepository get employeeRepository => _employeeRepository;
  static GetEmployeesUseCase get getEmployeesUseCase => _getEmployeesUseCase;
  static AddEmployeeUseCase get addEmployeeUseCase => _addEmployeeUseCase;
  static UpdateEmployeeUseCase get updateEmployeeUseCase =>
      _updateEmployeeUseCase;
  static DeleteEmployeeUseCase get deleteEmployeeUseCase =>
      _deleteEmployeeUseCase;
  static SearchEmployeesUseCase get searchEmployeesUseCase =>
      _searchEmployeesUseCase;
}

import 'package:equatable/equatable.dart';

import 'employee.dart';

class PaginatedEmployees extends Equatable {
  final List<Employee> items;
  final int currentPage;
  final int totalPages;
  final int pageSize;
  final int totalItems;
  final String? searchQuery;

  const PaginatedEmployees({
    required this.items,
    required this.currentPage,
    required this.totalPages,
    required this.pageSize,
    required this.totalItems,
    this.searchQuery,
  });

  bool get hasPrevious => currentPage > 1;
  bool get hasNext => currentPage < totalPages;

  @override
  List<Object?> get props => [
    items,
    currentPage,
    totalPages,
    pageSize,
    totalItems,
    searchQuery,
  ];
}
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../bloc/employee_bloc.dart';
import '../bloc/employee_event.dart';
import '../bloc/employee_state.dart';
import './add_edit_employee_page.dart';
import '../widgets/employee_list_tile.dart';

class EmployeeListPage extends StatefulWidget {
  @override
  State<EmployeeListPage> createState() => _EmployeeListPageState();
}

class _EmployeeListPageState extends State<EmployeeListPage> {
  late EmployeeBloc _employeeBloc;
  final TextEditingController _searchController = TextEditingController();

  void _fetchPage(int page, {String? searchQuery}) {
    _employeeBloc.add(
      FetchEmployeesEvent(page: page, searchQuery: searchQuery),
    );
  }

  @override
  void initState() {
    super.initState();
    _employeeBloc = context.read<EmployeeBloc>();
    _fetchPage(1);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Logout'),
        content: Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              final box = Hive.box('session');
              box.delete('token');
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/', (route) => false);
            },
            child: Text('Logout', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Employees'),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: _logout,
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search by name or email',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear),
                        onPressed: () {
                          _searchController.clear();
                          _fetchPage(1);
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {});
                if (value.isEmpty) {
                  _fetchPage(1);
                } else {
                  _employeeBloc.add(SearchEmployeesEvent(value));
                }
              },
            ),
          ),
          Expanded(
            child: BlocBuilder<EmployeeBloc, EmployeeState>(
              builder: (context, state) {
                if (state is EmployeeLoading) {
                  return Center(child: CircularProgressIndicator());
                } else if (state is EmployeeLoaded) {
                  if (state.employees.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people, size: 64, color: Colors.grey),
                          SizedBox(height: 16),
                          Text('No employees found'),
                        ],
                      ),
                    );
                  }
                  return Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: EdgeInsets.all(16),
                          itemCount: state.employees.length,
                          itemBuilder: (context, index) {
                            return EmployeeListTile(
                              employee: state.employees[index],
                              onEdit: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => AddEditEmployeePage(
                                      employee: state.employees[index],
                                    ),
                                  ),
                                );
                              },
                              onDelete: () {
                                showDialog(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: Text('Delete Employee'),
                                    content: Text(
                                      'Are you sure you want to delete ${state.employees[index].firstName}?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(ctx),
                                        child: Text('Cancel'),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          _employeeBloc.add(
                                            DeleteEmployeeEvent(
                                              state.employees[index].id ?? 0,
                                            ),
                                          );
                                          Navigator.pop(ctx);
                                        },
                                        child: Text(
                                          'Delete',
                                          style: TextStyle(color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Row(
                          children: [
                            Text('Page ${state.currentPage} of ${state.totalPages}'),
                            Spacer(),
                            Text(
                              '${state.totalItems} total',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                            SizedBox(width: 8),
                            OutlinedButton(
                              onPressed: state.hasPreviousPage
                                  ? () => _fetchPage(
                                      state.currentPage - 1,
                                      searchQuery: state.searchQuery,
                                    )
                                  : null,
                              child: Text('Previous'),
                            ),
                            SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: state.hasNextPage
                                  ? () => _fetchPage(
                                      state.currentPage + 1,
                                      searchQuery: state.searchQuery,
                                    )
                                  : null,
                              child: Text('Next'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else if (state is EmployeeError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.error, size: 64, color: Colors.red),
                        SizedBox(height: 16),
                        Text('Error: ${state.message}'),
                        SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            _fetchPage(1);
                          },
                          child: Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }
                return Center(child: Text('No data'));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddEditEmployeePage()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

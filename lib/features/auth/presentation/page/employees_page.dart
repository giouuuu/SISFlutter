import 'package:data_table_2/data_table_2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_kit/core/pages/widget/custom_elevated_btn.dart';
import 'package:flutter_kit/core/pages/widget/custom_text_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class EmployeesPage extends StatefulWidget {
  const EmployeesPage({super.key});

  @override
  State<EmployeesPage> createState() => _EmployeesPageState();
}

class _EmployeesPageState extends State<EmployeesPage> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final List<Map<String, String>> employees = List.generate(
    50, // Simulating 50 employees
    (index) => {
      "id": "${index + 1}",
      "name": "Employee ${index + 1}",
      "employeeType": index.isEven ? "Full Time" : "Part Time",
      "position": "Position ${index % 5 + 1}",
    },
  );

  // final List<Map<String, String>> employees = [];

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Employees',
                  style: themeData.textTheme.displayMedium!.copyWith(
                    color: themeData.colorScheme.inverseSurface,
                  ),
                ),
                CustomElevatedBtn(
                  title: 'Sync',
                  icon: LucideIcons.cloudUpload,
                  onPressed: () {},
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: themeData.colorScheme.onPrimary,

                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CustomElevatedBtn(
                              title: 'Add Employee',
                              icon: LucideIcons.userRoundPlus,
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return AlertDialog(
                                      title: const Text("Add Employee"),
                                      content: SizedBox(
                                        width: 500,
                                        child: Column(
                                          mainAxisSize:
                                              MainAxisSize
                                                  .min, // Prevents excessive height
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                // Profile Picture Upload
                                                GestureDetector(
                                                  onTap: () {
                                                    // TODO: Implement image picker
                                                  },
                                                  child: Stack(
                                                    children: [
                                                      const CircleAvatar(
                                                        radius: 60,
                                                        backgroundColor:
                                                            Colors.grey,
                                                        child: Icon(
                                                          LucideIcons.user,
                                                          size: 40,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                      Positioned(
                                                        bottom: 5,
                                                        right: 5,
                                                        child: CircleAvatar(
                                                          radius: 15,
                                                          backgroundColor:
                                                              Colors.blueAccent,
                                                          child: const Icon(
                                                            LucideIcons.camera,
                                                            size: 18,
                                                            color: Colors.white,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                const SizedBox(
                                                  width: 16,
                                                ), // Space between avatar and fields
                                                // Name Fields in a Column
                                                Expanded(
                                                  child: Column(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Expanded(
                                                            child: CustomTextField(
                                                              controller:
                                                                  firstNameController,
                                                              label:
                                                                  "First Name",
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            width: 8,
                                                          ),
                                                          Expanded(
                                                            child: CustomTextField(
                                                              controller:
                                                                  lastNameController,
                                                              label:
                                                                  "Last Name",
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      const SizedBox(height: 8),
                                                      CustomTextField(
                                                        controller:
                                                            emailController,
                                                        label: "Email",
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            // TODO: Handle employee data submission
                                            Navigator.of(context).pop();
                                          },
                                          child: const Text("OK"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                            SizedBox(
                              height: 40,
                              width: 300,
                              child: TextField(
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    LucideIcons.search,
                                  ), // Add an icon on the side
                                  fillColor: themeData.colorScheme.onPrimary,
                                  filled: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      20,
                                    ), // Make the border circular
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(20),
                                    borderSide: BorderSide(
                                      color: Colors.grey,
                                    ), // Optional: Customize border color
                                  ),
                                  labelText: 'Employee Search',
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child:
                            employees.isEmpty
                                ? Center(child: Text('No data of Employee yet'))
                                : Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: PaginatedDataTable2(
                                      wrapInCard: false,

                                      headingRowDecoration: BoxDecoration(
                                        color:
                                            themeData
                                                .colorScheme
                                                .secondaryContainer,
                                      ),
                                      columnSpacing: 12,
                                      horizontalMargin: 12,
                                      minWidth: 600,
                                      rowsPerPage: 10, // ✅ Enables pagination
                                      dataRowHeight: 56, // Row height
                                      headingRowHeight: 60, // Header height
                                      // headingRowColor: WidgetStateProperty.all(
                                      //   themeData.colorScheme.tertiary,
                                      // ),
                                      columns: const [
                                        DataColumn(label: Text('ID')),
                                        DataColumn(label: Text('Name')),
                                        DataColumn(label: Text('Type')),
                                        DataColumn(label: Text('Position')),
                                        DataColumn(label: Text('Actions')),
                                      ],
                                      source: EmployeeDataSource(
                                        colorScheme: themeData.colorScheme,
                                        employees,
                                      ), // Custom data source
                                    ),
                                  ),
                                ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✅ Custom Data Source for PaginatedDataTable2
class EmployeeDataSource extends DataTableSource {
  final ColorScheme colorScheme;
  final List<Map<String, String>> employees;
  EmployeeDataSource(this.employees, {required this.colorScheme});

  @override
  DataRow? getRow(int index) {
    if (index >= employees.length) return null;
    final employee = employees[index];
    return DataRow(
      cells: [
        DataCell(Text(employee["id"]!)),
        DataCell(Text(employee["name"]!)),
        DataCell(Text(employee["employeeType"]!)),
        DataCell(Text(employee["position"]!)),
        DataCell(
          Row(
            children: [
              IconButton(
                icon: Icon(
                  LucideIcons.userRoundPen,
                  color: colorScheme.tertiary,
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: Icon(LucideIcons.trash2, color: colorScheme.error),
                onPressed: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  bool get isRowCountApproximate => false;
  @override
  int get rowCount => employees.length;
  @override
  int get selectedRowCount => 0;
}

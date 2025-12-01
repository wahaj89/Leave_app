import 'package:flutter/material.dart';
import 'package:leave_application/api/api.dart';
import 'package:leave_application/model/leaves.dart';

class AddLeaveScreen extends StatefulWidget {
  const AddLeaveScreen({super.key});

  @override
  State<AddLeaveScreen> createState() => _AddLeaveScreenState();
}

class _AddLeaveScreenState extends State<AddLeaveScreen> {
  int? selectedStatus;

  final titleController = TextEditingController();
  final dateController = TextEditingController();
  final studentNameController = TextEditingController();
  final teacherNameController = TextEditingController();
  final commentsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Leave")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Leave Title',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: dateController,
                decoration: InputDecoration(
                  labelText: 'Date',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: studentNameController,
                decoration: InputDecoration(
                  labelText: "Student Name",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: teacherNameController,
                decoration: InputDecoration(
                  labelText: 'Teacher Name',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),

              TextFormField(
                controller: commentsController,
                decoration: InputDecoration(
                  labelText: "Comments",
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),

              // Status Dropdown
              DropdownButtonFormField(
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Status",
                ),
                value: selectedStatus,
                items: const [
                  DropdownMenuItem(value: 1, child: Text("Approved")),
                  DropdownMenuItem(value: 0, child: Text("Not Approved")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedStatus = value;
                  });
                },
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () async {
                  if (selectedStatus == null) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text("Please select status")));
                    return;
                  }

                  Leaves leave = Leaves(
                    title: titleController.text,
                    date: dateController.text,
                    studentName: studentNameController.text,
                    teacherName: teacherNameController.text,
                    comments: commentsController.text,
                    status: selectedStatus!,
                  );

                  var response = await Api().addLeave(leave);

                  if (response.statusCode == 200) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text("Leave added successfully")));
                  } else {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text("Failed to add leave")));
                  }
                },
                child: Text("Submit"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

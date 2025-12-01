import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:leave_application/LeaveApplication/addLeaveScreen.dart';
import 'package:leave_application/api/api.dart';
import 'package:leave_application/model/leaves.dart';

class LeavesScreen extends StatefulWidget {
  const LeavesScreen({super.key});

  @override
  State<LeavesScreen> createState() => _LeavesScreenState();
}

class _LeavesScreenState extends State<LeavesScreen> {
  List<Leaves> approvedLeaves = [];
  List<Leaves> notApprovedLeaves = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchLeaves();
  }

  void fetchLeaves() async {
    List<Leaves> leavesList = await Api().fetchLeaves();

    setState(() {
      approvedLeaves = leavesList.where((leave) => leave.status == 1).toList();
      notApprovedLeaves = leavesList.where((leave) => leave.status == 0).toList();
      isLoading = false;
    });
  }

 Widget buildSection(
    String title,
    List<Leaves> leaves,
    IconData icon,
    Color iconColor,
  ) {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
      const SizedBox(height: 10),

      // Green box background
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.shade200,
          borderRadius: BorderRadius.circular(16),
        ),
        child: leaves.isEmpty
            ? Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    "No Data Found",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                ),
              )
            : Column(
                children: leaves.map((leave) {
                  return Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Red or Green circle icon
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: iconColor.withOpacity(0.2),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(icon, color: iconColor, size: 28),
                        ),

                        const SizedBox(width: 12),

                        // Details
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                leave.title,
                                style: TextStyle(
                                    fontSize: 18, fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Text("Type: ${leave.title}"),
                              Text("Date: ${leave.date}"),
                              Text("Student: ${leave.studentName}"),
                              Text("Teacher: ${leave.teacherName}"),
                              Text("Comments: ${leave.comments}"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
      ),

      const SizedBox(height: 25),
    ],
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title:Center(child: Text("Leaves"),) ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  buildSection("Approved Leaves", approvedLeaves, Icons.check_circle, Colors.green),
                  buildSection("Not Approved Leaves", notApprovedLeaves, Icons.close, Colors.red),
                ],
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddLeaveScreen()),
          );
          // Refresh after adding new leave
          fetchLeaves();
        },
       
        tooltip: 'Add Leave',
         child: const Icon(Icons.add),
      ),
    );
  }
}

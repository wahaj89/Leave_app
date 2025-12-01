class Leaves {
  int? id;
  String title;
  String date;
  String studentName;
  String teacherName;
  String comments;
  int status;
  Leaves({
     this.id,
    required this.title,
    required this.date,
    required this.studentName,
    required this.teacherName,
    required this.comments,
    required this.status,
  });
  factory Leaves.fromMap(Map<String, dynamic> map) {
    return Leaves(
      id: map['id'],
      title: map['Title'],
      date: map['Leave_Date'],
      studentName: map['Student_Name'],
      teacherName: map['Teacher_Name'],
      comments: map['Comments'],
      status: map['status'],
    );
  }
 Map<String, dynamic> toMap() {
  return {
    "Title": title,
    "Leave_Date": date,
    "Student_Name": studentName,
    "Teacher_Name": teacherName,
    "Comments": comments,
    "status": status,
  };
}

  }


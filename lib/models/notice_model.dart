import 'package:cloud_firestore/cloud_firestore.dart';

class ExamNotice {
  final String id;
  final String academicYear;
  final String category;
  final String textContent;
  final String? fileUrl;
  final String? fileName;
  final String? fileType;
  final String date;
  final Timestamp timestamp;

  ExamNotice({
    required this.id,
    required this.academicYear,
    required this.category,
    required this.textContent,
    this.fileUrl,
    this.fileName,
    this.fileType,
    required this.date,
    required this.timestamp,
  });

  factory ExamNotice.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return ExamNotice(
      id: doc.id,
      academicYear: data['academicYear'],
      category: data['category'],
      textContent: data['textContent'],
      fileUrl: data['fileUrl'],
      fileName: data['fileName'],
      fileType: data['fileType'],
      date: data['date'],
      timestamp: data['timestamp'],
    );
  }
}

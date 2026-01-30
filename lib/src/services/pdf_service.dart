import 'dart:io';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:path_provider/path_provider.dart';
import '../models/course.dart';

class PdfService {
  static final PdfService _instance = PdfService._internal();
  static PdfService get instance => _instance;

  PdfService._internal();

  Future<void> generateAndShareReport(List<Course> courses, double gpa) async {
    final pdf = pw.Document();
    final font = await PdfGoogleFonts.nunitoExtraLight();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Header(
                level: 0,
                child: pw.Text('GPA Report', style: pw.TextStyle(font: font, fontSize: 24)),
              ),
              pw.SizedBox(height: 20),
              pw.Text('Overall GPA: ${gpa.toStringAsFixed(2)}', style: pw.TextStyle(font: font, fontSize: 18)),
              pw.SizedBox(height: 20),
              pw.Table.fromTextArray(
                context: context,
                data: <List<String>>[
                  <String>['Course', 'Credits', 'Grade', 'Semester'],
                  ...courses.map((course) => [
                        course.name,
                        course.credits.toString(),
                        course.grade,
                        course.semester
                      ]),
                ],
              ),
            ],
          );
        },
      ),
    );

    await Printing.sharePdf(bytes: await pdf.save(), filename: 'gpa_report.pdf');
  }
}

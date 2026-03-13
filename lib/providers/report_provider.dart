import 'package:flutter/material.dart';
import '../database/database_helper.dart';
import '../models/report_model.dart';

class ReportProvider with ChangeNotifier {

  List<Report> _reports = [];

  List<Report> get reports => _reports;

  Future loadReports() async {

    _reports = await DatabaseHelper.instance.getReports();

    notifyListeners();
  }

  Future addReport(Report report) async {

    await DatabaseHelper.instance.insertReport(report);

    await loadReports();
  }
}
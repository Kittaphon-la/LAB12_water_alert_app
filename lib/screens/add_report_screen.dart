import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/report_provider.dart';
import '../models/report_model.dart';

class AddReportScreen extends StatefulWidget {
  const AddReportScreen({super.key});

  @override
  State<AddReportScreen> createState() => _AddReportScreenState();
}

class _AddReportScreenState extends State<AddReportScreen> {

  final title = TextEditingController();
  final description = TextEditingController();
  final location = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Report Water Problem"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: title,
              decoration: const InputDecoration(
                labelText: "Problem Title",
              ),
            ),

            TextField(
              controller: description,
              decoration: const InputDecoration(
                labelText: "Description",
              ),
            ),

            TextField(
              controller: location,
              decoration: const InputDecoration(
                labelText: "Location",
              ),
            ),

            const SizedBox(height:20),

            ElevatedButton(

                onPressed: () async {

                  final report = Report(
                    title: title.text,
                    description: description.text,
                    location: location.text,
                  );

                  await Provider.of<ReportProvider>(
                      context,
                      listen:false
                  ).addReport(report);

                  Navigator.pop(context);

                },

                child: const Text("Submit Report")
            )

          ],
        ),
      ),
    );
  }
}
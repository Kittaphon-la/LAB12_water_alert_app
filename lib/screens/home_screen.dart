import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/report_provider.dart';
import 'add_report_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      Provider.of<ReportProvider>(context, listen: false).loadReports();
    });
  }

  Color getStatusColor(String status) {

    switch(status){
      case "Pending":
        return Colors.orange;

      case "Done":
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {

    final reports = Provider.of<ReportProvider>(context).reports;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Water Alert"),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: reports.length,

        itemBuilder: (context,index){

          final r = reports[index];

          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),

            child: ListTile(
              leading: const Icon(
                Icons.water_drop,
                color: Colors.blue,
                size: 32,
              ),

              title: Text(
                r.title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              subtitle: Text(r.location),

              trailing: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal:10,
                  vertical:4,
                ),

                decoration: BoxDecoration(
                  color: getStatusColor(r.status),
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Text(
                  r.status,
                  style: const TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          );

        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: (){

          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => const AddReportScreen()
              )
          );

        },

        child: const Icon(Icons.add),
      ),

    );
  }
}
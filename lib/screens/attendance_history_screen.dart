import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/attendance_record.dart';
import '../services/firebase_service.dart';

class AttendanceHistoryScreen extends StatefulWidget {
  const AttendanceHistoryScreen({Key? key}) : super(key: key);

  @override
  State<AttendanceHistoryScreen> createState() =>
      _AttendanceHistoryScreenState();
}

class _AttendanceHistoryScreenState extends State<AttendanceHistoryScreen> {
  List<AttendanceRecord> _attendanceRecords = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadAttendanceRecords();
  }

  Future<void> _loadAttendanceRecords() async {
    setState(() {
      _isLoading = true;
    });

    try {
      List<AttendanceRecord> records =
          await FirebaseService.getAttendanceRecords(DateTime.now());

      setState(() {
        _attendanceRecords = records;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading attendance records: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance History'),
        backgroundColor: Colors.green[800],
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.green[100],
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _attendanceRecords.isEmpty
          ? const Center(child: Text('No attendance records found'))
          : ListView.builder(
              itemCount: _attendanceRecords.length,
              itemBuilder: (context, index) {
                AttendanceRecord record = _attendanceRecords[index];
                return ListTile(
                  title: Text(record.userName),
                  subtitle: Text(
                    DateFormat('yyyy-MM-dd HH:mm:ss').format(record.timestamp),
                  ),
                  trailing: Text(
                    record.type == AttendanceType.checkIn
                        ? 'Check In'
                        : 'Check Out',
                  ),
                );
              },
            ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:notice_board/constant/colors.dart';

class SpecialEvents extends StatefulWidget {
  const SpecialEvents({super.key});

  @override
  State<SpecialEvents> createState() => _SpecialEventsState();
}

class _SpecialEventsState extends State<SpecialEvents> {
  String? selectedAcademicYear;
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'Department of Physical Sciences & Technology',
          style: TextStyle(color: Colors.white, fontSize: 19),
        ),
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: FirebaseDatabase.instance
            .ref('eventNotices')
            .orderByChild('timestamp')
            .onValue,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading events'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: Text('No events available'));
          }

          // Process events data
          Map<dynamic, dynamic> eventsMap =
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          List<Map<String, dynamic>> eventsList = [];

          eventsMap.forEach((key, value) {
            eventsList.add({'key': key, ...value});
          });

          eventsList.sort((a, b) =>
              (b['timestamp'] as int).compareTo(a['timestamp'] as int));

          // Extract unique academic years and categories
          Set<String> academicYearsSet = {};
          Set<String> categoriesSet = {};

          for (var event in eventsList) {
            if (event['academicYear'] != null) {
              academicYearsSet.add(event['academicYear'] as String);
            }
            if (event['category'] != null) {
              categoriesSet.add(event['category'] as String);
            }
          }

          List<String> academicYears = academicYearsSet.toList();
          academicYears.sort((a, b) => b.compareTo(a)); // Descending order

          List<String> categories = categoriesSet.toList();
          categories.sort();

          // Check and reset filters if options are no longer valid
          WidgetsBinding.instance.addPostFrameCallback((_) {
            bool shouldUpdate = false;
            if (selectedAcademicYear != null &&
                !academicYears.contains(selectedAcademicYear)) {
              selectedAcademicYear = null;
              shouldUpdate = true;
            }
            if (selectedCategory != null &&
                !categories.contains(selectedCategory)) {
              selectedCategory = null;
              shouldUpdate = true;
            }
            if (shouldUpdate) setState(() {});
          });

          // Apply filters
          List<Map<String, dynamic>> filteredEvents = eventsList.where((event) {
            bool academicMatch = selectedAcademicYear == null ||
                event['academicYear'] == selectedAcademicYear;
            bool categoryMatch = selectedCategory == null ||
                event['category'] == selectedCategory;
            return academicMatch && categoryMatch;
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: selectedAcademicYear,
                        hint: const Text('Select Academic Year'),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All Academic Years'),
                          ),
                          ...academicYears.map((year) => DropdownMenuItem(
                                value: year,
                                child: Text(year),
                              )),
                        ],
                        onChanged: (newValue) => setState(() {
                          selectedAcademicYear = newValue;
                        }),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: selectedCategory,
                        hint: const Text('Select Year/Semester'),
                        items: [
                          const DropdownMenuItem(
                            value: null,
                            child: Text('All Year/Semester'),
                          ),
                          ...categories.map((category) => DropdownMenuItem(
                                value: category,
                                child: Text(category),
                              )),
                        ],
                        onChanged: (newValue) => setState(() {
                          selectedCategory = newValue;
                        }),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: filteredEvents.isEmpty
                    ? const Center(child: Text('No events match the filters.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(16.0),
                        itemCount: filteredEvents.length,
                        itemBuilder: (context, index) {
                          final event = filteredEvents[index];
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            elevation: 3,
                            child: ListTile(
                              title: Text(
                                event['textContent'] ?? 'Event Notice',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 8),
                                  Text(
                                      'Academic Year: ${event['academicYear']}'),
                                  Text('Year/Semester: ${event['category']}'),
                                  Text('Date: ${DateFormat('yyyy-MM-dd').format(
                                    DateTime.fromMillisecondsSinceEpoch(
                                        event['timestamp']),
                                  )}'),
                                  if (event['fileUrl'] != null)
                                    InkWell(
                                      onTap: () => launchUrl(
                                          Uri.parse(event['fileUrl'])),
                                      child: Text(
                                        event['fileName'] ?? 'View Attachment',
                                        style: const TextStyle(
                                          color: Colors.blue,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

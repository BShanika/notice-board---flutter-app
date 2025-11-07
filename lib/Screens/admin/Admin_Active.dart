import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart'; // Import for date formatting

class Admin extends StatefulWidget {
  const Admin({super.key});

  @override
  State<Admin> createState() => _AdminState();
}

class _AdminState extends State<Admin> {
  final List<Map<String, dynamic>> _notices = []; // List to store notices
  final TextEditingController _textController = TextEditingController();
  String? _selectedCategory;
  final List<String> _categories = [
    'I.I',
    'I.II',
    'II.I',
    'II.II',
    'III.I',
    'III.II',
    'IV.I',
    'IV.II'
  ];

  // Function to add or update a notice
  void _addOrUpdateNotice({int? index}) {
    if (_textController.text.isNotEmpty && _selectedCategory != null) {
      setState(() {
        String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

        if (index == null) {
          // Add new notice
          _notices.add({
            'type': 'text',
            'content': _textController.text,
            'category': _selectedCategory,
            'date': currentDate,
          });
        } else {
          // Update existing notice
          _notices[index] = {
            'type': 'text',
            'content': _textController.text,
            'category': _selectedCategory,
            'date': currentDate,
          };
        }
        _textController.clear();
        _selectedCategory = null;
      });
    }
  }

  // Function to pick a file (PDF or image)
  Future<void> _pickFile({int? index}) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'jpeg', 'doc'],
    );

    if (result != null && _selectedCategory != null) {
      String? filePath = result.files.single.path;

      if (filePath != null) {
        File file = File(filePath);

        setState(() {
          String currentDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

          if (index == null) {
            _notices.add({
              'type': 'file',
              'content': file,
              'fileName': result.files.single.name,
              'category': _selectedCategory,
              'date': currentDate,
            });
          } else {
            // Update file notice
            _notices[index] = {
              'type': 'file',
              'content': file,
              'fileName': result.files.single.name,
              'category': _selectedCategory,
              'date': currentDate,
            };
          }
        });
      }
    }
  }

  // Function to delete a notice
  void _deleteNotice(int index) {
    setState(() {
      _notices.removeAt(index);
    });
  }

  // Function to edit a notice
  void _editNotice(int index) {
    final notice = _notices[index];
    if (notice['type'] == 'text') {
      _textController.text = notice['content'];
      _selectedCategory = notice['category'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(210, 207, 65, 65),
        title: const Text('Admin Notice Board'),
        actions: [
          IconButton(
            icon: const Icon(Icons.pageview),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => DisplayNotices(notices: _notices)),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Dropdown to select category
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              hint: const Text('Select Category'),
              items: _categories
                  .map((category) => DropdownMenuItem(
                        value: category,
                        child: Text(category),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategory = value;
                });
              },
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Notice Category',
              ),
            ),
            const SizedBox(height: 40),

            // Text field for adding a text notice
            TextFormField(
              controller: _textController,
              decoration: InputDecoration(
                labelText: 'Enter Notice Text',
                border: const OutlineInputBorder(),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () => _addOrUpdateNotice(),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Button to pick a file (PDF/Image)
            ElevatedButton.icon(
              onPressed: _pickFile,
              icon: const Icon(Icons.upload_file),
              label: const Text('Upload PDF/Image'),
            ),

            const SizedBox(height: 20),

            // Display the list of notices (text, PDF, image)
            Expanded(
              child: ListView.builder(
                itemCount: _notices.length,
                itemBuilder: (context, index) {
                  final notice = _notices[index];

                  // Create a card-like display similar to Facebook posts
                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Display notice details (content or file)
                          Text(
                            notice['type'] == 'text'
                                ? notice['content']
                                : notice['fileName'],
                            style: const TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          const SizedBox(height: 5),
                          // Category and Date
                          Text(
                            'Category: ${notice['category']} (Date: ${notice['date']})',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                          const SizedBox(height: 5),
                          // Edit/Delete actions
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () {
                                  _editNotice(index);
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => _deleteNotice(index),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Page to display all notices
class DisplayNotices extends StatelessWidget {
  final List<Map<String, dynamic>> notices;

  const DisplayNotices({Key? key, required this.notices}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('View Notices'),
      ),
      body: ListView.builder(
        itemCount: notices.length,
        itemBuilder: (context, index) {
          final notice = notices[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: ListTile(
              title: notice['type'] == 'text'
                  ? Text(notice['content'])
                  : Text(notice['fileName']),
              subtitle: Text(
                  'Category: ${notice['category']} (Date: ${notice['date']})'),
            ),
          );
        },
      ),
    );
  }
}

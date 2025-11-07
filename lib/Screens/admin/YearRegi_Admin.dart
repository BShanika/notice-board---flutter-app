import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:notice_board/constant/colors.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class YearRegiAdmin extends StatefulWidget {
  final Map<String, dynamic>? editData;
  final String? docId;

  const YearRegiAdmin({super.key, this.editData, this.docId});

  @override
  State<YearRegiAdmin> createState() => _YearRegiAdminState();
}

class _YearRegiAdminState extends State<YearRegiAdmin> {
  final TextEditingController _academicYearController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  String? _selectedCategory;
  File? _selectedFile;
  String? _selectedFileName;
  String? _selectedFileType;
  String? _editingKey;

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

  final DatabaseReference _databaseRef =
      FirebaseDatabase.instance.ref('yearRegistrationNotices');
  final FirebaseStorage _storage = FirebaseStorage.instance;

  @override
  void initState() {
    super.initState();
    if (widget.editData != null) {
      _academicYearController.text = widget.editData!['academicYear'] ?? '';
      _selectedCategory = widget.editData!['category'];
      _textController.text = widget.editData!['textContent'] ?? '';
      _selectedFileName = widget.editData!['fileName'];
      _selectedFileType = widget.editData!['fileType'];
      _editingKey = widget.docId;
    }
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'png', 'doc', 'mp4'],
    );

    if (result != null && result.files.single.path != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
        _selectedFileName = result.files.single.name;
        _selectedFileType =
            _getFileType(result.files.single.extension?.toLowerCase());
      });
    }
  }

  String _getFileType(String? ext) {
    if (['pdf', 'doc'].contains(ext)) return 'document';
    if (['jpg', 'png'].contains(ext)) return 'image';
    if (['mp4'].contains(ext)) return 'video';
    return 'other';
  }

  Future<String?> _uploadFile(File? file) async {
    if (file == null) return null;

    try {
      final String fileName =
          '${DateTime.now().millisecondsSinceEpoch}_${_selectedFileName}';
      final Reference storageRef =
          _storage.ref().child('yearregi_notices/$fileName');
      await storageRef.putFile(file);
      return await storageRef.getDownloadURL();
    } catch (e) {
      _showError('File upload failed: ${e.toString()}');
      return null;
    }
  }

  Future<void> _addOrUpdateNotice() async {
    if (_academicYearController.text.isEmpty ||
        _selectedCategory == null ||
        _textController.text.isEmpty) {
      _showError('Please fill all required fields');
      return;
    }

    final String? fileUrl = await _uploadFile(_selectedFile);
    final String? existingFileUrl = widget.editData?['fileUrl'];

    final Map<String, dynamic> noticeData = {
      'academicYear': _academicYearController.text,
      'category': _selectedCategory,
      'textContent': _textController.text,
      'fileUrl': fileUrl ?? existingFileUrl,
      'fileName': _selectedFileName,
      'fileType': _selectedFileType,
      'timestamp': ServerValue.timestamp,
    };

    try {
      if (_editingKey != null) {
        await _databaseRef.child(_editingKey!).update(noticeData);
      } else {
        DatabaseReference newRef = _databaseRef.push();
        await newRef.set(noticeData);
        _editingKey = newRef.key;
      }
      _resetForm();
      Navigator.pop(context);
    } catch (e) {
      _showError('Error saving notice: ${e.toString()}');
    }
  }

  void _resetForm() {
    _academicYearController.clear();
    _textController.clear();
    _selectedCategory = null;
    _selectedFile = null;
    _selectedFileName = null;
    _selectedFileType = null;
    _editingKey = null;
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text('Year Registration Notice Admin',
            style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.visibility),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => const DisplayYearregiNotices()),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextFormField(
                controller: _academicYearController,
                decoration: const InputDecoration(
                  labelText: 'Academic Year',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                hint: const Text('Year & Semester'),
                items: _categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedCategory = value),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Year & Semester',
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _textController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Notice Text',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _pickFile,
                icon: const Icon(Icons.attach_file),
                label: const Text('Attach File'),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
              if (_selectedFileName != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(_getFileIcon(_selectedFileType), size: 24),
                      const SizedBox(width: 8),
                      Expanded(child: Text(_selectedFileName!)),
                    ],
                  ),
                ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _addOrUpdateNotice,
                icon: const Icon(Icons.save),
                label: Text(
                    _editingKey == null ? 'Publish Notice' : 'Update Notice'),
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      _editingKey == null ? Colors.green : Colors.blue,
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _getFileIcon(String? fileType) {
    switch (fileType) {
      case 'document':
        return Icons.insert_drive_file;
      case 'image':
        return Icons.image;
      case 'video':
        return Icons.videocam;
      default:
        return Icons.attach_file;
    }
  }
}

class DisplayYearregiNotices extends StatelessWidget {
  const DisplayYearregiNotices({super.key});

  void _navigateToEdit(BuildContext context, Map<String, dynamic> notice) {
    final editData = Map<String, dynamic>.from(notice);
    editData.remove('key');
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => YearRegiAdmin(
          editData: editData,
          docId: notice['key'],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Published Year Registration Notices',
            style: TextStyle(color: Colors.white)),
        backgroundColor: AppColors.primary,
      ),
      body: StreamBuilder<DatabaseEvent>(
        stream: FirebaseDatabase.instance
            .ref('yearRegistrationNotices')
            .orderByChild('timestamp')
            .onValue,
        builder: (context, snapshot) {
          if (snapshot.hasError)
            return const Center(child: Text('Error loading notices'));
          if (!snapshot.hasData || snapshot.data!.snapshot.value == null) {
            return const Center(child: CircularProgressIndicator());
          }

          Map<dynamic, dynamic> noticesMap =
              snapshot.data!.snapshot.value as Map<dynamic, dynamic>;
          List<Map<String, dynamic>> noticesList = [];

          noticesMap.forEach((key, value) {
            noticesList.add({
              'key': key,
              ...value,
            });
          });

          noticesList.sort((a, b) =>
              (b['timestamp'] as int).compareTo(a['timestamp'] as int));

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: noticesList.length,
            itemBuilder: (context, index) {
              final notice = noticesList[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 8),
                elevation: 3,
                child: ListTile(
                  title: Text(
                    notice['textContent'] ?? 'Attachment Notice',
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text('Academic Year: ${notice['academicYear']}'),
                      Text('Year/Semester: ${notice['category']}'),
                      Text('Date: ${DateFormat('yyyy-MM-dd').format(
                        DateTime.fromMillisecondsSinceEpoch(
                            notice['timestamp']),
                      )}'),
                      if (notice['fileUrl'] != null)
                        InkWell(
                          onTap: () => launchUrl(Uri.parse(notice['fileUrl'])),
                          child: const Text(
                            'View Attachment',
                            style: TextStyle(
                              color: Colors.blue,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () => _navigateToEdit(context, notice),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _deleteNotice(context, notice['key']),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _deleteNotice(BuildContext context, String key) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Notice'),
        content: const Text('Are you sure you want to delete this notice?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              try {
                await FirebaseDatabase.instance
                    .ref('yearRegistrationNotices')
                    .child(key)
                    .remove();
                Navigator.pop(context);
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Delete failed: ${e.toString()}')),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

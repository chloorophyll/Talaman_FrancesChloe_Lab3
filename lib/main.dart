import 'package:flutter/material.dart';

const Color lostColor = Colors.red; 
const Color foundColor = Colors.green; 
const Color lostBg = Color(0xFFE3F2FD);
const Color foundBg = Color(0xFFE1F5FE); 

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: LostFoundScreen(),
    );
  }
}

class LostFoundItem {
  String id;
  bool isLost; 
  String description;
  String location;

  LostFoundItem({
    required this.id,
    required this.isLost,
    required this.description,
    required this.location,
  });
}

class LostFoundScreen extends StatefulWidget {
  @override
  State<LostFoundScreen> createState() => _LostFoundScreenState();
}

class _LostFoundScreenState extends State<LostFoundScreen> {
  final List<LostFoundItem> _items = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Lost and Found')),
      body: _items.isEmpty
          ? Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.search_off_rounded, size: 72, color: Colors.blue),
                    SizedBox(height: 16),
                    Text(
                      'Have you lost an item?',
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Report it here, or check if someone found it.',
                      style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () => _openForm(),
                      icon: Icon(Icons.add),
                      label: Text('Report an Item'),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    contentPadding: EdgeInsets.all(12),
                    leading: Icon(
                      item.isLost ? Icons.error_outline : Icons.check_circle_outline,
                      color: item.isLost ? lostColor : foundColor,
                    ),
                    title: Text(
                      item.description,
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: item.isLost ? lostBg : foundBg,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            item.isLost ? 'Lost' : 'Found',
                            style: TextStyle(
                              color: item.isLost ? lostColor : foundColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        SizedBox(width: 6),
                        Text(item.location),
                      ],
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit),
                          onPressed: () => _openForm(existing: item),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete),
                          onPressed: () => _confirmDelete(item),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        child: Icon(Icons.add),
      ),
    );
  }

  void _openForm({LostFoundItem? existing}) {
    final formKey = GlobalKey<FormState>();
    final descController = TextEditingController(text: existing?.description ?? '');
    final locController = TextEditingController(text: existing?.location ?? '');
    bool isLost = existing?.isLost ?? true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(existing == null ? 'New Listing' : 'Edit Listing'),
              content: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    DropdownButtonFormField<bool>(
                      value: isLost,
                      items: [
                        DropdownMenuItem(value: true, child: Text('Lost')),
                        DropdownMenuItem(value: false, child: Text('Found')),
                      ],
                      onChanged: (val) => setDialogState(() => isLost = val!),
                    ),
                    TextFormField(
                      controller: descController,
                      decoration: InputDecoration(labelText: 'Description'),
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? 'Description is required'
                          : null,
                    ),
                    TextFormField(
                      controller: locController,
                      decoration: InputDecoration(labelText: 'Location'),
                      validator: (val) => (val == null || val.trim().isEmpty)
                          ? 'Location is required'
                          : null,
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      _saveItem(
                        existing: existing,
                        isLost: isLost,
                        description: descController.text.trim(),
                        location: locController.text.trim(),
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text('Save'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _saveItem({
    LostFoundItem? existing,
    required bool isLost,
    required String description,
    required String location,
  }) {
    setState(() {
      if (existing == null) {
        // CREATE
        _items.add(LostFoundItem(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          isLost: isLost,
          description: description,
          location: location,
        ));
      } else {
        // UPDATE
        existing.isLost = isLost;
        existing.description = description;
        existing.location = location;
      }
    });
  }

  void _confirmDelete(LostFoundItem item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Remove listing?'),
        content: Text('This will permanently remove "${item.description}". This can\'t be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _items.removeWhere((i) => i.id == item.id));
              Navigator.pop(context);
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
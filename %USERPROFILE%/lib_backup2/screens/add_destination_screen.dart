import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/destination.dart';

class AddDestinationScreen extends StatefulWidget {
  const AddDestinationScreen({super.key});

  @override
  State<AddDestinationScreen> createState() => _AddDestinationScreenState();
}

class _AddDestinationScreenState extends State<AddDestinationScreen> {
  final _nameController = TextEditingController();
  final _countryController = TextEditingController();
  final _descriptionController = TextEditingController();
  Category _category = Category.ville;
  bool _isPriority = false;

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _save() {
    final name = _nameController.text.trim();
    final country = _countryController.text.trim();
    if (name.isEmpty || country.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Le nom et le pays sont obligatoires')),
      );
      return;
    }
    final destination = Destination(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      country: country,
      category: _category,
      description: _descriptionController.text.trim().isEmpty
          ? 'Aucune description.'
          : _descriptionController.text.trim(),
      imagePath: 'assets/images/default.jpg',
      isPriority: _isPriority,
    );
    Navigator.pop(context, destination);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajouter un lieu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nom du lieu',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _countryController,
              decoration: const InputDecoration(
                labelText: 'Pays',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            Text('Catégorie', style: Theme.of(context).textTheme.titleMedium),
            for (final c in Category.values)
              RadioListTile<Category>(
                title: Text(c.label),
                value: c,
                groupValue: _category,
                onChanged: (value) {
                  if (value != null) setState(() => _category = value);
                },
              ),
            CheckboxListTile(
              title: const Text('À visiter en priorité'),
              value: _isPriority,
              onChanged: (value) =>
                  setState(() => _isPriority = value ?? false),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Enregistrer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import '../data/destinations_data.dart';
import '../models/category.dart';
import '../models/destination.dart';
import '../widgets/category_chips.dart';
import '../widgets/destination_card.dart';
import 'add_destination_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Destination> _destinations = buildSampleDestinations();
  bool _isGrid = true;
  Category? _selectedCategory;
  String _query = '';

  List<Destination> get _filtered {
    return _destinations.where((d) {
      final matchCategory =
          _selectedCategory == null || d.category == _selectedCategory;
      final q = _query.toLowerCase();
      final matchQuery = d.name.toLowerCase().contains(q) ||
          d.country.toLowerCase().contains(q);
      return matchCategory && matchQuery;
    }).toList();
  }

  void _showMessage(String text) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(text)));
  }

  void _toggleFavorite(Destination d) {
    setState(() => d.isFavorite = !d.isFavorite);
    _showMessage(d.isFavorite
        ? '${d.name} ajouté aux favoris'
        : '${d.name} retiré des favoris');
  }

  void _togglePriority(Destination d) {
    setState(() => d.isPriority = !d.isPriority);
    _showMessage(d.isPriority
        ? '${d.name} marqué à visiter en priorité'
        : 'Priorité retirée pour ${d.name}');
  }

  Future<void> _openDetail(Destination d) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(destination: d)),
    );
    if (!mounted) return;
    setState(() {}); // rafraîchit les favoris modifiés dans le détail
  }

  Future<void> _addDestination() async {
    final result = await Navigator.push<Destination>(
      context,
      MaterialPageRoute(builder: (_) => const AddDestinationScreen()),
    );
    if (result != null) {
      setState(() => _destinations.insert(0, result));
    }
  }

  Widget _buildCard(Destination d, {required bool isGrid}) {
    return DestinationCard(
      destination: d,
      isGrid: isGrid,
      onTap: () => _openDetail(d),
      onLongPress: () => _toggleFavorite(d),
      onDoubleTap: () => _togglePriority(d),
    );
  }

  Widget _buildGrid(List<Destination> items) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.8,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: items.length,
      itemBuilder: (context, i) => _buildCard(items[i], isGrid: true),
    );
  }

  Widget _buildList(List<Destination> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final d = items[i];
        return Dismissible(
          key: ValueKey(d.id),
          direction: DismissDirection.endToStart,
          background: Container(
            color: Colors.red,
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (_) {
            setState(() => _destinations.remove(d));
            _showMessage('${d.name} supprimé');
          },
          child: _buildCard(d, isGrid: false),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filtered;
    return Scaffold(
      appBar: AppBar(
        title: const Text('TravelMate'),
        actions: [
          IconButton(
            tooltip: _isGrid ? 'Afficher en liste' : 'Afficher en grille',
            icon: Icon(_isGrid ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _isGrid = !_isGrid),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Rechercher une destination',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          CategoryChips(
            selected: _selectedCategory,
            onSelected: (c) => setState(() => _selectedCategory = c),
          ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('Aucune destination trouvée'))
                : (_isGrid ? _buildGrid(items) : _buildList(items)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addDestination,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }
}
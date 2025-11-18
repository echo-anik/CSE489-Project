import 'package:flutter/material.dart';

class BuildConfiguratorScreen extends StatefulWidget {
  const BuildConfiguratorScreen({super.key});

  @override
  State<BuildConfiguratorScreen> createState() => _BuildConfiguratorScreenState();
}

class _BuildConfiguratorScreenState extends State<BuildConfiguratorScreen> {
  final Map<String, dynamic> _selectedComponents = {};
  final List<String> _categories = [
    'CPU',
    'GPU',
    'Motherboard',
    'RAM',
    'Storage',
    'PSU',
    'Case',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Build Configurator'),
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _selectedComponents.isNotEmpty
                ? () {
                    _showSaveBuildDialog();
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: _selectedComponents.isNotEmpty
                ? () {
                    // TODO: Implement share
                  }
                : null,
          ),
        ],
      ),
      body: Column(
        children: [
          // Compatibility and Performance Summary
          _buildSummaryCard(),

          // Component Selection List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final hasComponent = _selectedComponents.containsKey(category);

                return _buildComponentSlot(
                  category: category,
                  hasComponent: hasComponent,
                  onTap: () => _selectComponent(category),
                  onRemove: hasComponent
                      ? () => _removeComponent(category)
                      : null,
                );
              },
            ),
          ),

          // Bottom Summary Bar
          _buildBottomBar(),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    final componentCount = _selectedComponents.length;
    final hasIssues = false; // TODO: Calculate from compatibility service

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildScoreIndicator(
                  label: 'Compatibility',
                  score: 85,
                  color: Colors.green,
                ),
                _buildScoreIndicator(
                  label: 'Gaming',
                  score: 72,
                  color: Colors.blue,
                ),
                _buildScoreIndicator(
                  label: 'Productivity',
                  score: 68,
                  color: Colors.purple,
                ),
              ],
            ),
            if (hasIssues) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.orange.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.orange),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.warning, color: Colors.orange, size: 20),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '2 compatibility warnings found',
                        style: TextStyle(color: Colors.orange[800]),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // TODO: Show compatibility details
                      },
                      child: const Text('View'),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildScoreIndicator({
    required String label,
    required int score,
    required Color color,
  }) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 60,
              height: 60,
              child: CircularProgressIndicator(
                value: score / 100,
                strokeWidth: 6,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation<Color>(color),
              ),
            ),
            Text(
              '$score',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildComponentSlot({
    required String category,
    required bool hasComponent,
    required VoidCallback onTap,
    VoidCallback? onRemove,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Category Icon
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: hasComponent
                      ? Theme.of(context).primaryColor.withOpacity(0.1)
                      : Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getCategoryIcon(category),
                  color: hasComponent
                      ? Theme.of(context).primaryColor
                      : Colors.grey,
                ),
              ),
              const SizedBox(width: 16),

              // Component Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      hasComponent
                          ? 'Sample Component Name'
                          : 'Not selected',
                      style: TextStyle(
                        color: hasComponent ? Colors.black87 : Colors.grey,
                      ),
                    ),
                    if (hasComponent) ...[
                      const SizedBox(height: 4),
                      Text(
                        '\$299.99',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Action Button
              if (hasComponent)
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: onRemove,
                  color: Colors.red,
                )
              else
                const Icon(
                  Icons.add_circle_outline,
                  color: Colors.grey,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomBar() {
    final totalPrice = _selectedComponents.values.fold<double>(
      0,
      (sum, component) => sum + 299.99, // TODO: Use actual price
    );
    final totalTdp = _selectedComponents.values.fold<int>(
      0,
      (sum, component) => sum + 75, // TODO: Use actual TDP
    );

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total: \$${totalPrice.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'TDP: ${totalTdp}W | ${_selectedComponents.length}/7 components',
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: _selectedComponents.isNotEmpty
                ? () {
                    _showSaveBuildDialog();
                  }
                : null,
            child: const Text('Save Build'),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'cpu':
        return Icons.memory;
      case 'gpu':
        return Icons.videogame_asset;
      case 'motherboard':
        return Icons.developer_board;
      case 'ram':
        return Icons.storage;
      case 'storage':
        return Icons.sd_storage;
      case 'psu':
        return Icons.power;
      case 'case':
        return Icons.computer;
      default:
        return Icons.device_unknown;
    }
  }

  void _selectComponent(String category) {
    // TODO: Navigate to component selection screen
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.9,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        expand: false,
        builder: (context, scrollController) {
          return Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: Row(
                  children: [
                    Text(
                      'Select $category',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              // Component List
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: ListTile(
                        leading: const Icon(Icons.computer),
                        title: Text('Sample $category $index'),
                        subtitle: const Text('\$299.99 • Mid-Range'),
                        onTap: () {
                          setState(() {
                            _selectedComponents[category] = {
                              'name': 'Sample $category $index',
                              'price': 299.99,
                            };
                          });
                          Navigator.pop(context);
                        },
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

  void _removeComponent(String category) {
    setState(() {
      _selectedComponents.remove(category);
    });
  }

  void _showSaveBuildDialog() {
    final nameController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Save Build'),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'Build Name',
            hintText: 'My Gaming PC',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Save build to database
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Build saved successfully'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

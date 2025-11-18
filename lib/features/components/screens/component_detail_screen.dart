import 'package:flutter/material.dart';

class ComponentDetailScreen extends StatelessWidget {
  final String componentId;

  const ComponentDetailScreen({
    super.key,
    required this.componentId,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: Load component data from database
    return Scaffold(
      appBar: AppBar(
        title: const Text('Component Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              // TODO: Implement share
            },
          ),
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              // TODO: Implement wishlist
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Component Image
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.grey[200],
              child: const Icon(
                Icons.computer,
                size: 100,
                color: Colors.grey,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand and Name
                  Text(
                    'Brand Name',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sample Component Name',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 16),

                  // Performance Tier Badge
                  Wrap(
                    spacing: 8,
                    children: [
                      Chip(
                        label: const Text('Mid-Range'),
                        backgroundColor: Colors.blue.withOpacity(0.2),
                        labelStyle: const TextStyle(
                          color: Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Chip(
                        label: const Text('75W TDP'),
                        avatar: const Icon(Icons.flash_on, size: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Price Section
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Best Price',
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              Text(
                                '\$299.99',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context).primaryColor,
                                    ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'From: Retailer Name',
                            style: TextStyle(color: Colors.grey),
                          ),
                          const SizedBox(height: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              // TODO: Show all prices
                            },
                            icon: const Icon(Icons.shopping_cart),
                            label: const Text('View All Prices'),
                            style: ElevatedButton.styleFrom(
                              minimumSize: const Size(double.infinity, 48),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Specifications
                  Text(
                    'Specifications',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _buildSpecRow('Cores', '8'),
                          const Divider(),
                          _buildSpecRow('Threads', '16'),
                          const Divider(),
                          _buildSpecRow('Base Clock', '3.6 GHz'),
                          const Divider(),
                          _buildSpecRow('Boost Clock', '4.7 GHz'),
                          const Divider(),
                          _buildSpecRow('TDP', '75W'),
                          const Divider(),
                          _buildSpecRow('Socket', 'AM5'),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Add to Build Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        _showAddToBuildDialog(context);
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Add to Build'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpecRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddToBuildDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add to Build'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.add_circle_outline),
              title: const Text('New Build'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Create new build and add component
              },
            ),
            const Divider(),
            const Text('Or add to existing build:'),
            const SizedBox(height: 8),
            // TODO: Show existing builds list
            ListTile(
              leading: const Icon(Icons.computer),
              title: const Text('My Gaming PC'),
              subtitle: const Text('5/7 components'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Add to existing build
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }
}

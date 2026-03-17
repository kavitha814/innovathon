import 'package:flutter/material.dart';
import '../service_model.dart';

class ProvidersListScreen extends StatelessWidget {
  const ProvidersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy list of providers for UI prototype
    final List<ServiceProvider> providers = [
      ServiceProvider(
        id: '1',
        name: 'John Doe',
        category: 'Electrician',
        rating: 4.8,
        reviews: 120,
        pricePerHour: 450,
        experience: '10+ Years',
        experienceYears: 10,
        location: 'Koramangala',
        imageUrl: '',
        isVerified: true,
      ),
      ServiceProvider(
        id: '2',
        name: 'Jane Smith',
        category: 'Plumber',
        rating: 4.5,
        reviews: 85,
        pricePerHour: 350,
        experience: '5 Years',
        experienceYears: 5,
        location: 'Indiranagar',
        imageUrl: '',
        isVerified: false,
      ),
      ServiceProvider(
        id: '3',
        name: 'Robert Wilson',
        category: 'AC Repair',
        rating: 4.9,
        reviews: 210,
        pricePerHour: 600,
        experience: '12 Years',
        experienceYears: 12,
        location: 'Whitefield',
        imageUrl: '',
        isVerified: true,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.all(32.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Service Providers', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.add),
                label: const Text('Add New Provider'),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SizedBox(
                  width: 1000,
                  child: DataTable(
                    columnSpacing: 24,
                    columns: const [
                      DataColumn(label: Text('Name', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Category', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Experience', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Location', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Rating', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: providers.map((provider) => DataRow(
                      cells: [
                        DataCell(Text(provider.name)),
                        DataCell(Text(provider.category)),
                        DataCell(Text('${provider.experienceYears} Years')),
                        DataCell(Text(provider.location)),
                        DataCell(Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star, color: Colors.amber, size: 16),
                            const SizedBox(width: 4),
                            Text(provider.rating.toString()),
                          ],
                        )),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: provider.isVerified ? Colors.green.withValues(alpha: 0.1) : Colors.orange.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              provider.isVerified ? 'Verified' : 'Pending',
                              style: TextStyle(color: provider.isVerified ? Colors.green : Colors.orange, fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              IconButton(icon: const Icon(Icons.edit, size: 20, color: Colors.blue), onPressed: () {}),
                              IconButton(icon: const Icon(Icons.delete, size: 20, color: Colors.red), onPressed: () {}),
                              if (!provider.isVerified)
                                TextButton(onPressed: () {}, child: const Text('Verify')),
                            ],
                          ),
                        ),
                      ],
                    )).toList(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'trip.dart';
import 'trip_model.dart';
import 'trip_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Trip> trips = List.from(mockTrips);
  String search = "";
  @override
  Widget build(BuildContext context) {
    final filteredTrips = trips.where((trip) {
      return trip.title.toLowerCase().contains(search.toLowerCase());
    }).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Trips')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search Trips',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  search = value;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredTrips.length,
              itemBuilder: (context, index) {
                final trip = filteredTrips[index];
                return ListTile(
                  title: Text(trip.title),
                  subtitle: Text('${trip.date} *${trip.Status}'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TripDetailScreen(trip: trip),
                      ),
                    );
                    setState(() {
                      {}
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

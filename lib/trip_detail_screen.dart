import 'package:flutter/material.dart';
import 'trip_model.dart';

class TripDetailScreen extends StatefulWidget {
  final Trip trip;
  const TripDetailScreen({super.key, required this.trip});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  @override
  Widget build(BuildContext context) {
    final trip = widget.trip;
    return Scaffold(
      appBar: AppBar(title: const Text('Trip Details')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(trip.title, style: const TextStyle(fontSize: 18)),
            Text("Date: ${trip.date}"),
            Text('Pickup: ${trip.pickup}'),
            Text('Drop : ${trip.drop}'),
            const SizedBox(height: 20),
            DropdownButton<String>(
              value: trip.Status,
              items: trip.Status == 'Booked'
                  ? ['Booked', 'Completed', 'Cancelled']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList()
                  : [trip.Status]
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    trip.Status = value;
                  });
                  Navigator.pop(context);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}

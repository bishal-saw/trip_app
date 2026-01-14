import 'trip_model.dart';

final List<Trip> mockTrips = [
  Trip(
    id: 1,
    title: "Downtown Seattle to Sea-Tac",
    date: "2026-01-20",
    Status: "Booked",
    pickup: "Hotel A",
    drop: "Sea-Tac",
  ),
  Trip(
    id: 2,
    title: "Sea-Tac to Downtown Seattle",
    date: "2026-01-22",
    Status: "Completed",
    pickup: "Sea-Tac",
    drop: "Hotel B",
  ),
  Trip(
    id: 3,
    title: "Private Car: Bellevue to Sea-Tac",
    date: "2026-01-25",
    Status: "Booked",
    pickup: "Bellevue",
    drop: "Sea-Tac",
  ),
];

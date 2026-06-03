import 'package:flutter/material.dart';
import 'package:travel_app/models/trip.dart';
import 'package:travel_app/widget/trip_item.dart';

class CategoryTripsScreen extends StatefulWidget {
  static const screenRoute = '/category_trips';

  final List<Trip> availableTrips;

  CategoryTripsScreen(this.availableTrips);

  @override
  State<CategoryTripsScreen> createState() => _CategoryTripsScreenState();
}

class _CategoryTripsScreenState extends State<CategoryTripsScreen> {
  late String categoryTitle;
  late List<Trip> displayTrip;
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    final routeArgument =
        ModalRoute.of(context)!.settings.arguments as Map<String, String>;
    final categoryId = routeArgument['id'];
    categoryTitle = routeArgument['title']!;
    displayTrip = widget.availableTrips.where((trip) {
      return trip.categories.contains(categoryId);
    }).toList();
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
  }

  void _removeTrip(String tripId) {
    setState(() {
      displayTrip.removeWhere((trip) => trip.id == tripId);
    });
  }

  // final String categoriId;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle!)),
      body: ListView.builder(
        itemBuilder: (ctx, index) {
          return TripItem(
            id: displayTrip[index].id,
            title: displayTrip[index].title,
            imageurl: displayTrip[index].imageUrl,
            duration: displayTrip[index].duration,
            tripType: displayTrip[index].tripType,
            season: displayTrip[index].season,
            // removeItem: _removeTrip,
          );
        },
        itemCount: displayTrip.length,
      ),
    );
  }
}

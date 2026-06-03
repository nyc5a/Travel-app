import 'package:flutter/material.dart';
import 'package:travel_app/widget/trip_item.dart';
import '../models/trip.dart';

class FavoritsScreen extends StatelessWidget {
  final List<Trip> favoriteTrip;

  FavoritsScreen(this.favoriteTrip);

  @override
  Widget build(BuildContext context) {
    if(favoriteTrip.isEmpty){
      return Center(child: Text('هذه صفحة المفضلات'));
    }
    else{
      return ListView.builder(
        itemBuilder: (ctx, index) {
          return TripItem(
            id: favoriteTrip[index].id,
            title: favoriteTrip[index].title,
            imageurl: favoriteTrip[index].imageUrl,
            duration: favoriteTrip[index].duration,
            tripType: favoriteTrip[index].tripType,
            season: favoriteTrip[index].season,
            // removeItem: _removeTrip,
          );
        },
        itemCount: favoriteTrip.length,
      );
    }
  }
}

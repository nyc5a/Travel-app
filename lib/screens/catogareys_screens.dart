import 'package:flutter/material.dart';
import '../app_data.dart';
import '../widget/categorty_item.dart';

class CatogareysScreens extends StatelessWidget {
  const CatogareysScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return  GridView(
        padding: EdgeInsets.all(10),
        gridDelegate:SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 200,
        childAspectRatio: 7 / 8,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10),
        children: 
          categoriesData.map( (categoryData) =>  CategoryItem(categoryData.id,categoryData.title, categoryData.imageUrl),).toList(),
      );
  }
}
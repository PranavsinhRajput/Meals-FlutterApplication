import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meals_details.dart';
import 'package:meals/widgets/meal_item.dart';

class MealsScreen extends StatelessWidget{
  const MealsScreen({
    super.key, 
    this.title, 
    required this.melas,
  });

  final String? title;
  final List<Meal> melas;


  void selectMeal(BuildContext context, Meal meal){
    Navigator.of(context).push(
      MaterialPageRoute(builder: (ctx) => 
        MealsDetailsScreen(
          meal: meal,
          ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget content =  Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Uh Oh ... Nothing here!', style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              
              ),
            ),
            const SizedBox(height: 16,),
            Text('Try Selection Differnet Category', style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
              ),
            )
          ],
        ),
      );
      
     

    if(melas.isNotEmpty){
      content =  ListView.builder(
        itemCount: melas.length,
      itemBuilder: (ctx, index) => MealItem(
        meal: melas[index], 
        onSelectMeal: (meal) 
          {selectMeal(context, meal);
        },
      ),
    );

    }

    if (title == null){
      return content;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(title!),
      ),
      body: content,
    );
  }
}
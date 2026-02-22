import 'package:flutter/material.dart';
import 'package:flutter_shopping_list_app/models/grocery_item.dart';

class GroceryList extends StatelessWidget {
  const GroceryList({
    super.key,
    required this.groceriesList,
    required this.onDismissed,
  });

  final void Function(GroceryItem grocery) onDismissed;

  final List<GroceryItem> groceriesList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
      child: ListView.builder(
        itemCount: groceriesList.length,
        itemBuilder: (context, index) {
          final grocery = groceriesList[index];

          return Dismissible(
            key: ValueKey(grocery.id),
            background: Container(
              color: Colors.red[200],
            ),
            child: ListTile(
              title: Text(grocery.name),
              leading: Container(
                width: 24,
                height: 24,
                color: grocery.category.color,
              ),
              trailing: Text(grocery.quantity.toString()),
            ),
            onDismissed: (direction) {
              onDismissed(grocery);
            },
          );
        },
      ),
    );
  }
}

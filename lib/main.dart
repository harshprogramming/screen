import 'package:flutter/material.dart';

void main() {
  runApp(const RecipeBookApp());
}

class RecipeBookApp extends StatelessWidget {
  const RecipeBookApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Book',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomeScreen(),
    );
  }
}

class Recipe {
  final String id;
  final String name;
  final List<String> ingredients;
  final List<String> instructions;

  const Recipe({
    required this.id,
    required this.name,
    required this.ingredients,
    required this.instructions,
  });
}

const sampleRecipes = <Recipe>[
  Recipe(
    id: 'g1',
    name: 'Grilled Cheese',
    ingredients: [
      '2 slices sandwich bread',
      '2–3 slices cheddar (or any melty cheese)',
      '1–2 tbsp softened butter',
    ],
    instructions: [
      'Butter one side of each bread slice.',
      'Heat a skillet over medium heat.',
      'Place one slice, butter side down; add cheese; top with second slice, butter side up.',
      'Cook until golden, 2–3 min; flip and cook until cheese melts.',
    ],
  ),
  Recipe(
    id: 'g2',
    name: 'French Toast',
    ingredients: [
      '4 slices thick bread (brioche/texas toast)',
      '2 eggs',
      '1/2 cup milk',
      '1 tsp vanilla extract',
      '1/2 tsp cinnamon',
      'Pinch of salt',
      'Butter for cooking',
      'Maple syrup (to serve)',
    ],
    instructions: [
      'Whisk eggs, milk, vanilla, cinnamon, and salt.',
      'Dip each bread slice to soak both sides.',
      'Cook in buttered skillet over medium heat until golden on both sides.',
      'Serve with maple syrup.',
    ],
  ),
  Recipe(
    id: 'g3',
    name: 'Pancakes',
    ingredients: [
      '1 cup all-purpose flour',
      '2 tbsp sugar',
      '2 tsp baking powder',
      'Pinch of salt',
      '3/4 cup milk (plus more if needed)',
      '1 egg',
      '2 tbsp melted butter',
      '1/2 tsp vanilla (optional)',
    ],
    instructions: [
      'Whisk flour, sugar, baking powder, and salt.',
      'In another bowl whisk milk, egg, butter, and vanilla.',
      'Combine just until no dry pockets (some lumps ok). Rest 5 minutes.',
      'Cook 1/4-cup scoops on a medium skillet until bubbles form; flip and cook through.',
    ],
  ),
  Recipe(
    id: 'g4',
    name: 'Waffles',
    ingredients: [
      '1 cup all-purpose flour',
      '2 tbsp sugar',
      '1 1/2 tsp baking powder',
      'Pinch of salt',
      '3/4 cup milk',
      '1 egg',
      '2 tbsp melted butter or oil',
      '1/2 tsp vanilla',
    ],
    instructions: [
      'Preheat waffle iron.',
      'Whisk dry ingredients. Whisk milk, egg, butter, and vanilla separately.',
      'Combine just until mixed.',
      'Cook in waffle iron until golden and crisp.',
    ],
  ),
  Recipe(
    id: 'g5',
    name: 'Scrambled Eggs',
    ingredients: [
      '3 eggs',
      '1–2 tbsp milk or cream (optional)',
      '1 tbsp butter',
      'Salt & pepper',
      'Chives (optional)',
    ],
    instructions: [
      'Beat eggs with milk/cream, salt, and pepper.',
      'Melt butter in a nonstick pan on low–medium.',
      'Pour in eggs; stir gently with a spatula, pushing from edges to center.',
      'Remove slightly underdone; residual heat finishes cooking. Garnish with chives.',
    ],
  ),
];

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Recipes')),
      body: ListView.separated(
        itemCount: sampleRecipes.length,
        separatorBuilder: (_, __) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final r = sampleRecipes[index];
          return ListTile(
            title: Text(r.name),
            subtitle: Text('${r.ingredients.length} ingredients'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => DetailsScreen(recipe: r)),
              );
            },
          );
        },
      ),
    );
  }
}

class DetailsScreen extends StatelessWidget {
  final Recipe recipe;
  const DetailsScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            Text('Ingredients', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            ...recipe.ingredients.map(
                  (ing) => ListTile(
                dense: true,
                leading: const Icon(Icons.circle, size: 8, color: Colors.black),
                minLeadingWidth: 10,
                horizontalTitleGap: 8,
                title: Text(ing),
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(vertical: -2),
              ),
            ),
            const SizedBox(height: 16),
            Text('Instructions', style: textTheme.titleLarge),
            const SizedBox(height: 8),
            ...List.generate(recipe.instructions.length, (i) {
              final step = recipe.instructions[i];
              return ListTile(
                dense: true,
                leading: CircleAvatar(
                  radius: 12,
                  child: Text('${i + 1}', style: const TextStyle(fontSize: 12)),
                ),
                title: Text(step),
                contentPadding: EdgeInsets.zero,
                visualDensity: const VisualDensity(vertical: -2),
              );
            }),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/dish.dart';

const pork = UlamCategory(
  id: 'pork',
  name: 'Pork',
  tagalogName: 'Baboy',
  icon: Icons.lunch_dining,
  color: Colors.pink,
);
const chicken = UlamCategory(
  id: 'chicken',
  name: 'Chicken',
  tagalogName: 'Manok',
  icon: Icons.egg_alt,
  color: Colors.amber,
);
const beef = UlamCategory(
  id: 'beef',
  name: 'Beef',
  tagalogName: 'Baka',
  icon: Icons.kebab_dining,
  color: Colors.brown,
);
const seafood = UlamCategory(
  id: 'seafood',
  name: 'Seafood',
  tagalogName: 'Isda at Lamang-dagat',
  icon: Icons.set_meal,
  color: Colors.blue,
);
const vegetables = UlamCategory(
  id: 'vegetables',
  name: 'Vegetables',
  tagalogName: 'Gulay',
  icon: Icons.eco,
  color: Colors.green,
);
const soup = UlamCategory(
  id: 'soup',
  name: 'Soup',
  tagalogName: 'Sabaw',
  icon: Icons.soup_kitchen,
  color: Colors.deepOrange,
);

const List<UlamCategory> categories = [
  pork,
  chicken,
  beef,
  seafood,
  vegetables,
  soup,
];

const List<Dish> dishes = [
  // Pork
  Dish(
    id: 'adobong-baboy',
    name: 'Adobong Baboy',
    category: pork,
    description:
        'Pork braised in soy sauce, vinegar, garlic and bay leaves '
        'until tender and glossy.',
    cookMinutes: 60,
    ingredients: [
      'Pork belly',
      'Soy sauce',
      'Vinegar',
      'Garlic',
      'Bay leaves',
      'Peppercorns',
    ],
  ),
  Dish(
    id: 'lechon-kawali',
    name: 'Lechon Kawali',
    category: pork,
    description:
        'Boiled then deep-fried pork belly with crackling skin, '
        'served with liver sauce or spiced vinegar.',
    cookMinutes: 90,
    ingredients: ['Pork belly', 'Salt', 'Peppercorns', 'Bay leaves', 'Oil'],
  ),
  Dish(
    id: 'menudo',
    name: 'Menudo',
    category: pork,
    description:
        'Diced pork and liver stewed in tomato sauce with potatoes, '
        'carrots and raisins.',
    cookMinutes: 50,
    ingredients: [
      'Pork',
      'Pork liver',
      'Tomato sauce',
      'Potatoes',
      'Carrots',
      'Raisins',
    ],
  ),
  Dish(
    id: 'sisig',
    name: 'Sisig',
    category: pork,
    description:
        'Chopped grilled pork with onions, chili and calamansi, '
        'served sizzling.',
    cookMinutes: 45,
    ingredients: ['Pork face and ears', 'Onion', 'Chili', 'Calamansi', 'Egg'],
  ),
  // Chicken
  Dish(
    id: 'chicken-adobo',
    name: 'Chicken Adobo',
    category: chicken,
    description:
        'Chicken simmered in soy sauce, vinegar and garlic. '
        'The classic Filipino ulam.',
    cookMinutes: 45,
    ingredients: ['Chicken', 'Soy sauce', 'Vinegar', 'Garlic', 'Bay leaves'],
  ),
  Dish(
    id: 'chicken-afritada',
    name: 'Chicken Afritada',
    category: chicken,
    description:
        'Chicken stewed in tomato sauce with potatoes, carrots and '
        'bell peppers.',
    cookMinutes: 45,
    ingredients: [
      'Chicken',
      'Tomato sauce',
      'Potatoes',
      'Carrots',
      'Bell pepper',
    ],
  ),
  Dish(
    id: 'chicken-inasal',
    name: 'Chicken Inasal',
    category: chicken,
    description:
        'Grilled chicken marinated in calamansi, lemongrass and '
        'annatto oil.',
    cookMinutes: 60,
    ingredients: [
      'Chicken',
      'Calamansi',
      'Lemongrass',
      'Annatto oil',
      'Garlic',
    ],
  ),
  // Beef
  Dish(
    id: 'beef-caldereta',
    name: 'Beef Caldereta',
    category: beef,
    description:
        'Rich beef stew with tomato sauce, liver spread, potatoes '
        'and olives.',
    cookMinutes: 120,
    ingredients: [
      'Beef',
      'Tomato sauce',
      'Liver spread',
      'Potatoes',
      'Bell pepper',
      'Olives',
    ],
  ),
  Dish(
    id: 'bistek-tagalog',
    name: 'Bistek Tagalog',
    category: beef,
    description:
        'Thin beef slices in soy sauce and calamansi, topped with '
        'onion rings.',
    cookMinutes: 40,
    ingredients: ['Beef sirloin', 'Soy sauce', 'Calamansi', 'Onion'],
  ),
  Dish(
    id: 'kare-kare',
    name: 'Kare-Kare',
    category: beef,
    description:
        'Oxtail and vegetables in a thick peanut sauce, served with '
        'bagoong.',
    cookMinutes: 150,
    ingredients: [
      'Oxtail',
      'Peanut butter',
      'Eggplant',
      'String beans',
      'Pechay',
      'Bagoong',
    ],
  ),
  // Seafood
  Dish(
    id: 'daing-na-bangus',
    name: 'Daing na Bangus',
    category: seafood,
    description:
        'Milkfish marinated in vinegar and garlic, then fried until '
        'crisp.',
    cookMinutes: 30,
    ingredients: ['Bangus', 'Vinegar', 'Garlic', 'Peppercorns', 'Salt'],
  ),
  Dish(
    id: 'ginataang-hipon',
    name: 'Ginataang Hipon',
    category: seafood,
    description: 'Shrimp cooked in coconut milk with squash and string beans.',
    cookMinutes: 30,
    ingredients: ['Shrimp', 'Coconut milk', 'Squash', 'String beans', 'Garlic'],
  ),
  Dish(
    id: 'escabeche',
    name: 'Escabeche',
    category: seafood,
    description:
        'Fried fish topped with a sweet and sour sauce and '
        'vegetables.',
    cookMinutes: 35,
    ingredients: [
      'Tilapia',
      'Vinegar',
      'Sugar',
      'Bell pepper',
      'Carrots',
      'Ginger',
    ],
  ),
  // Vegetables
  Dish(
    id: 'pinakbet',
    name: 'Pinakbet',
    category: vegetables,
    description: 'Mixed vegetables sautéed with shrimp paste.',
    cookMinutes: 30,
    ingredients: [
      'Squash',
      'Eggplant',
      'Okra',
      'Ampalaya',
      'String beans',
      'Bagoong',
    ],
  ),
  Dish(
    id: 'ginisang-monggo',
    name: 'Ginisang Monggo',
    category: vegetables,
    description: 'Mung bean stew with malunggay or ampalaya leaves.',
    cookMinutes: 45,
    ingredients: ['Mung beans', 'Garlic', 'Onion', 'Tomato', 'Malunggay'],
  ),
  Dish(
    id: 'laing',
    name: 'Laing',
    category: vegetables,
    description: 'Dried taro leaves simmered in coconut milk with chili.',
    cookMinutes: 60,
    ingredients: [
      'Taro leaves',
      'Coconut milk',
      'Chili',
      'Ginger',
      'Shrimp paste',
    ],
  ),
  // Soup
  Dish(
    id: 'sinigang-na-baboy',
    name: 'Sinigang na Baboy',
    category: soup,
    description: 'Sour tamarind soup with pork and vegetables.',
    cookMinutes: 75,
    ingredients: [
      'Pork ribs',
      'Tamarind',
      'Radish',
      'Kangkong',
      'String beans',
      'Tomato',
    ],
  ),
  Dish(
    id: 'tinolang-manok',
    name: 'Tinolang Manok',
    category: soup,
    description: 'Ginger chicken soup with green papaya and chili leaves.',
    cookMinutes: 45,
    ingredients: [
      'Chicken',
      'Ginger',
      'Green papaya',
      'Chili leaves',
      'Fish sauce',
    ],
  ),
  Dish(
    id: 'bulalo',
    name: 'Bulalo',
    category: soup,
    description: 'Beef shank and bone marrow soup with corn and cabbage.',
    cookMinutes: 180,
    ingredients: ['Beef shank', 'Corn', 'Cabbage', 'Pechay', 'Peppercorns'],
  ),
];

List<Dish> dishesIn(UlamCategory category) => [
  for (final dish in dishes)
    if (dish.category == category) dish,
];

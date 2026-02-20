// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
import 'package:food_app/home.dart';

class RecipeDetailPage extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailPage({
    super.key,
    required this.recipe,
  });

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();

  static Widget _circleIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon),
    );
  }

  static Widget _tabButton(String text, bool isActive) {
    return Expanded(
      child: Container(
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isActive ? const Color(0xff0E3E3E) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }


  static Widget _ingredientItem({
    required String name, 
    required int qty, 
    required String image,
    required VoidCallback onAdd,
    required VoidCallback onRemove,
  }) {
  return Padding(
    padding: const EdgeInsets.only(right: 12),
    child: Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
          )
        ],
      ),
      child: Row(
        children: [
          // INGREDIENT IMAGE
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Ingredient name
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ),

          // Quantity stepper
          Row(
            children: [
              GestureDetector(
                onTap: onRemove,
                child: _qtyButton(Icons.remove),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Text(
                  qty.toString(),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ),
              GestureDetector(
                onTap: onAdd,
                child: _qtyButton(Icons.add),
              )
            ],
          )
          // Row(
          //   children: [
          //     _qtyButton(Icons.remove),
          //     Padding(
          //       padding: const EdgeInsets.symmetric(horizontal: 10),
          //       child: Text(
          //         qty,
          //         style: const TextStyle(
          //           fontSize: 14,
          //           fontWeight: FontWeight.w600,
          //           color: Colors.black,
          //         ),
          //       ),
          //     ),
          //     _qtyButton(Icons.add),
          //   ],
          // ),
        ],
      ),
    ),
  );
}


  static Widget _qtyButton(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(
        icon,
        size: 16,
        color: Colors.grey.shade700,
      ),
    );
  }
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {

  bool showIngredients = true;

  Map<String, int>ingredientQty = {
    'Tortilla Chips': 2,
    'Avocado': 1,
    'Red Cabbage': 9,
    'Peanuts': 1,
    'Red Onions': 1,
  };


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Column(
            children: [
              
            
              // IMAGE PLACEHOLDER AREA
            
              Stack(
                children: [
                  Container(
                    height: 260,
                    width: double.infinity,
                    // color: Colors.grey.shade300,
                    decoration: BoxDecoration(
                  
                      image: DecorationImage(image: AssetImage(widget.recipe.image), fit: BoxFit.cover)
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                            gradient:LinearGradient(colors: [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.8),
                        Colors.white.withOpacity(0.5),
                        Colors.white.withOpacity(0.3),
                        Colors.white.withOpacity(0.2),
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0.1),
                        Colors.white.withOpacity(0),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter
                        ),
                        
                      ),
                    ), 
                  ),
              
                  Positioned(
                    top: 16,
                    left: 16,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: RecipeDetailPage._circleIcon(Icons.close),
                    )
                  ),
              
                  Positioned(
                    top: 16,
                    right: 16,
                    child: RecipeDetailPage._circleIcon(Icons.favorite_border),
                  ),
                ],
              ),
              
              
              // MAIN RECIPE CARD
              
              Container(
                transform: Matrix4.translationValues(0, -40, 0),
                padding: const EdgeInsets.all(20),
                // margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
              
                    // Title + Time
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            widget.recipe.title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.access_time, size: 14, color: Colors.grey),
                            const SizedBox(width: 4),
                            Text(
                              widget.recipe.time,
                              style: const TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
              
                    const SizedBox(height: 8),
              
                    // Description
                    Text(
                      widget.recipe.description,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
                    ),
              
                    const SizedBox(height: 6),
              
                    // View More
                    GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'View More',
                        style: TextStyle(
                          color: Color(0xFF1C6B63),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
              
                    const SizedBox(height: 20),
              
                    // Nutrition
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const _NutritionItem(
                          icon: Icons.grain_outlined,
                          value: '65g',
                          label: 'Carbs',
                        ),
                        const _NutritionItem(
                          icon: Icons.fitness_center_outlined,
                          value: '27g',
                          label: 'Proteins',
                        ),
                        _NutritionItem(
                          icon: Icons.local_fire_department_outlined,
                          value: widget.recipe.kcal.toString(),
                          label: 'Kcal',
                        ),
                        const _NutritionItem(
                          icon: Icons.opacity_outlined,
                          value: '91g',
                          label: 'Fats',
                        ),
                      ],
                    ),
              
                    const SizedBox(height: 20),
              
                    // Tabs
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child:  Row(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  showIngredients = true;
                                });
                              },
                              child: RecipeDetailPage._tabButton(
                                'Ingredients',
                                showIngredients,
                              ),
                            ),
                          ),
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  showIngredients = false;
                                });
                              },
                              child: RecipeDetailPage._tabButton(
                                'Instructions',
                                !showIngredients,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              
              // INGREDIENTS LIST
            showIngredients?
              Padding(
                padding: const EdgeInsets.only(left: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
              
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Ingredients',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          Spacer(),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap
                            ),
                            child: Text("Add All To Cart"),
                          ),
                        
                        ],
                      ),
                    ),
              
                    Column(
                      children: [
                        Text(
                          "6 Items",
                          style: TextStyle(
                            // fontSize: 4,
                            color: Colors.grey,
                          ),
                        )
                      ],
                    ),
              
              
                    const SizedBox(height: 12),

                    //================
                    //TORTILLA CHIPS
                    // RecipeDetailPage._ingredientItem('Tortilla Chips', '2','assets/images/ingredients/tortilla.jpg'),
                    RecipeDetailPage._ingredientItem(
                      name: 'Tortilla Chips',
                      qty: ingredientQty['Tortilla Chips']!,
                      image: 'assets/images/ingredients/tortilla.jpg',
                      onAdd: () {
                        setState(() {
                          ingredientQty['Tortilla Chips'] =
                              ingredientQty['Tortilla Chips']! + 1;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (ingredientQty['Tortilla Chips']! > 0) {
                            ingredientQty['Tortilla Chips'] =
                                ingredientQty['Tortilla Chips']! - 1;
                          }
                        });
                      },
                    ),

                    //===================
                    //AVOCADO
                    // RecipeDetailPage._ingredientItem('Avocado', '1','assets/images/ingredients/avocado.jpg'),
                    RecipeDetailPage._ingredientItem(
                      name: 'Avocado',
                      qty: ingredientQty['Avocado']!,
                      image: 'assets/images/ingredients/avocado.jpg',
                      onAdd: () {
                        setState(() {
                          ingredientQty['Avocado'] =
                              ingredientQty['Avocado']! + 1;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (ingredientQty['Avocado']! > 0) {
                            ingredientQty['Avocado'] =
                                ingredientQty['Avocado']! - 1;
                          }
                        });
                      },
                    ),

                    //============
                    //RED CABBAGE
                    // RecipeDetailPage._ingredientItem('Red Cabbage', '9','assets/images/ingredients/red_cabbage.jpg'),
                    RecipeDetailPage._ingredientItem(
                      name: 'Red Cabbage',
                      qty: ingredientQty['Red Cabbage']!,
                      image: 'assets/images/ingredients/red_cabbage.jpg',
                      onAdd: () {
                        setState(() {
                          ingredientQty['Red Cabbage'] =
                              ingredientQty['Red Cabbage']! + 1;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (ingredientQty['Red Cabbage']! > 0) {
                            ingredientQty['Red Cabbage'] =
                                ingredientQty['Red Cabbage']! - 1;
                          }
                        });
                      },
                    ),

                    //==============
                    //PEANUT
                    // RecipeDetailPage._ingredientItem('Peanuts', '1','assets/images/ingredients/peanut.jpg'),
                    RecipeDetailPage._ingredientItem(
                      name: 'Peanuts',
                      qty: ingredientQty['Peanuts']!,
                      image: 'assets/images/ingredients/peanut.jpg',
                      onAdd: () {
                        setState(() {
                          ingredientQty['Peanuts'] =
                              ingredientQty['Peanuts']! + 1;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (ingredientQty['Peanuts']! > 0) {
                            ingredientQty['Peanuts'] =
                                ingredientQty['Peanuts']! - 1;
                          }
                        });
                      },
                    ),

                    //===============
                    //RED ONION
                    // RecipeDetailPage._ingredientItem('Red Onions', '1','assets/images/ingredients/red_onion.jpg'),
                    RecipeDetailPage._ingredientItem(
                      name: 'Red Onions',
                      qty: ingredientQty['Red Onions']!,
                      image: 'assets/images/ingredients/red_onion.jpg',
                      onAdd: () {
                        setState(() {
                          ingredientQty['Red Onions'] =
                              ingredientQty['Red Onions']! + 1;
                        });
                      },
                      onRemove: () {
                        setState(() {
                          if (ingredientQty['Red Onions']! > 0) {
                            ingredientQty['Red Onions'] =
                                ingredientQty['Red Onions']! - 1;
                          }
                        });
                      },
                    ),

              
                    const SizedBox(height: 20),
              
                    // Add to cart button
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 12, right: 12),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff77C4C7),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            onPressed: () {},
                            child: const Text(
                              'Add To Cart',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
              
                    const SizedBox(height: 30),
              
              
                    // CREATOR SECTION
              
                    const Text(
                      'Creator',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
              
                    const SizedBox(height: 12),
              
                    Row(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image: AssetImage('assets/images/creator/cook.jpg'),
                              fit: BoxFit.cover,
                            )
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Natalia Luca',
                              style: TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,  
                              ),
                            ),
                            Text(
                              'I am the author and Recipe developer',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
              
                    const SizedBox(height: 30),
              
                
                    // RELATED RECIPES
                
                    Padding(
                      padding: const EdgeInsets.only(right: 12),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Related Recipes',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Colors.black,
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text('See All')
                          ),
                        ],
                      ),
                    ),
              
                    const SizedBox(height: 12),
              
                    SizedBox(
                      height: 190,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: relatedRecipes.length,
                        itemBuilder: (context,index) {
                          final recipe = relatedRecipes[index];
              
                          return Padding(
                            padding: const EdgeInsets.only(right: 12, top: 12, bottom: 12),
                            child: Container(
                              width: 140,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [BoxShadow(
                                  color: Colors.black.withOpacity(0.08),
                                  blurRadius: 10,
                                )]
                                // border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // IMAGE HOLDER
                                  Padding(
                                    padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
                                    child: Container(
                                      height: 110,
                                      width: double.infinity,
                                      decoration: BoxDecoration(
                                        color: Colors.grey.shade100,
                                        borderRadius: BorderRadius.circular(20),
                                        image: DecorationImage(
                                          image: AssetImage(recipe.image),
                                          fit: BoxFit.cover,
                                        )
                                      ),
                                    ),
                                  ),
              
                                  const SizedBox(height: 8),
              
                                  // TEXT BELOW IMAGE
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 10),
                                    child: Text(
                                      recipe.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
              
                    const SizedBox(height: 40),
                  ],
                ),
              )
              :Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  '1. Prepare all ingredient\n'
                  '2. Chop vegitable\n'
                  '3. Mix every thing well\n'
                  '4. Serve fresh',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                    height: 1.6,
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}

class _NutritionItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _NutritionItem({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            size: 18,
            color: Colors.grey.shade700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            // fontWeight: FontWeight.w100,
            fontSize: 16,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}




class RelatedRecipe {
  final String title;
  // ignore: prefer_typing_uninitialized_variables
  final image; 

  RelatedRecipe({
    required this.title,
    required this.image,
  });
}

final List<RelatedRecipe> relatedRecipes = [
  RelatedRecipe(
    title: 'Egg & Avocado',
    image: 'assets/images/related/egg_avocado.jpg',
  ),
  RelatedRecipe(
    title: 'Bowl of Rice',
    image: 'assets/images/related/bowl_rice.jpg',
  ),
  RelatedRecipe(
    title: 'Chicken Salad',
    image: 'assets/images/related/chicken_salad.jpg',
  ),
];



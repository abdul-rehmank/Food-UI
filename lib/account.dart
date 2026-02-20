// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';

class AccountPage extends StatelessWidget {

  final List<Map<String, String>> favorites = [
  {
    'title': 'Sunny Egg & Toast Avocado',
    'author': 'Alice Fala',
    'image': 'assets/images/favorites/avocado_egg.jpg',
    'avatar': 'assets/images/creator/cook.jpg',
  },
  {
    'title': 'Bowl of noodle with beef',
    'author': 'James Spader',
    'image': 'assets/images/favorites/noodle_beef.jpg',
    'avatar': 'assets/images/creator/cook.jpg',
  },
  {
    'title': 'Easy homemade beef burger',
    'author': 'Agnes',
    'image': 'assets/images/favorites/burger_beef.jpg',
    'avatar': 'assets/images/creator/cook.jpg',
  },
  {
    'title': 'Half boiled egg sandwich',
    'author': 'Natalia Luca',
    'image': 'assets/images/favorites/egg_sandwich.jpg',
    'avatar': 'assets/images/creator/cook.jpg',
  },
];

  AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
              
                    
                    // HEADER
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox(width: 40),
                        const Text(
                          'Account',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.settings_outlined),
                        ),
                      ],
                    ),
              
                    const SizedBox(height: 24),
              
                  
                    // PROFILE CARD
      
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // Profile Image Placeholder
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              shape: BoxShape.circle,
                              image: DecorationImage(
                                image: AssetImage('assets/images/creator/cook.jpg'),
                                fit: BoxFit.cover,
                              )
                            ),
                          ),
                          const SizedBox(width: 12),
              
                          // Name & Role
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Natalia Luca',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Recipe Developer',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
              
                          const Spacer(),
              
                          // Arrow Button
                          Container(
                            width: 32,
                            height: 32,
                            decoration: const BoxDecoration(
                              color: Color(0xff0E3E3E),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.arrow_forward,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
              
                    const SizedBox(height: 32),
              
              
                    // MY FAVORITES HEADER
        
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'My Favorites',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text(
                            'See All',
                            style: TextStyle(
                              color: Color(0xff77C4C7),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
              
                    const SizedBox(height: 16),
              
          
                    // FAVORITES GRID
      
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: favorites.length,
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.68,
                      ),
                      itemBuilder: (context, index) {
                        final item = favorites[index];
                        return _favoriteCard(
                          title: item['title']!,
                          author: item['author']!,
                          image: item['image']!,
                          avatar: item['avatar']!,
                        );
                      },
                    ),

              
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
    );
  }

  // Widget _favoriteCard({
  //   required String title,
  //   required String author,
  //   required String image,
  //   required String avatar,
  // }) {
  //   return Container(
  //     padding: const EdgeInsets.all(10),
  //     decoration: BoxDecoration(
  //       color: Colors.white,
  //       borderRadius: BorderRadius.circular(16),
  //       boxShadow: [
  //         BoxShadow(
  //           color: Colors.black.withOpacity(0.05),
  //           blurRadius: 10,
  //           offset: const Offset(0, 5),
  //         ),
  //       ],
  //     ),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.start,
  //       children: [
  //         // Image Placeholder
  //         Stack(
  //           children: [
  //             Container(
  //               height: 110,
  //               decoration: BoxDecoration(
  //                 color: Colors.grey.shade200,
  //                 borderRadius: BorderRadius.circular(12),
  //               ),
  //             ),
  //             Positioned(
  //               top: 8,
  //               right: 8,
  //               child: Container(
  //                 padding: const EdgeInsets.all(4),
  //                 decoration: const BoxDecoration(
  //                   color: Colors.white,
  //                   shape: BoxShape.circle,
  //                 ),
  //                 child: const Icon(
  //                   Icons.favorite,
  //                   size: 14,
  //                   color: Color(0xff77C4C7),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),

  //         const SizedBox(height: 10),

  //         const Text(
  //           'Recipe Title',
  //           maxLines: 2,
  //           overflow: TextOverflow.ellipsis,
  //           style: TextStyle(
  //             fontSize: 14,
  //             fontWeight: FontWeight.w600,
  //             color: Colors.black
  //           ),
  //         ),

  //         const SizedBox(height: 6),

  //         const Text(
  //           'Author Name',
  //           style: TextStyle(
  //             fontSize: 12,
  //             color: Colors.grey,
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}

Widget _favoriteCard({
  required String title,
  required String author,
  required String image,
  required String avatar,
}) {
  return Container(
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // IMAGE
        AspectRatio(
          aspectRatio: 1.2,
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.favorite,
                    size: 14,
                    color: Color(0xff77C4C7),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 8),

        // TITLE
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),

        const SizedBox(height: 6),

        // AUTHOR
        Row(
          children: [
            CircleAvatar(
              radius: 10,
              backgroundImage: AssetImage(avatar),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                author,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}

import 'package:flutter/material.dart' hide CarouselController;
import 'package:provider/provider.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:kopiku/providers/menu_provider.dart';
import 'package:kopiku/shared/theme.dart';
import 'package:kopiku/widgets/menu_card.dart';
import 'package:kopiku/screens/cart_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedCategory = 'Semua';

  @override
  Widget build(BuildContext context) {
    final menuProvider = Provider.of<MenuProvider>(context);
    final categories = ['Semua', ...menuProvider.categories];
    final displayedMenus = selectedCategory == 'Semua'
        ? menuProvider.menus
        : menuProvider.getByCategory(selectedCategory);

    final List<Map<String, String>> promos = [
      {'image': 'https://images.unsplash.com/photo-1509042239860-f550ce710b93'},
      {'image': 'https://images.unsplash.com/photo-1495474472287-4d71bcdd2085'},
      {'image': 'https://images.unsplash.com/photo-1541167760496-162955ed8a9f'},
    ];

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => setState(() {}),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Halo, Coffee Lovers!', style: AppTextStyles.body),
                          Text('Kopiku App', style: AppTextStyles.title.copyWith(fontSize: 24)),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const CartScreen()),
                        ),
                        icon: Icon(Icons.shopping_bag_outlined, color: AppColors.primary, size: 28),
                      ),
                    ],
                  ),
                ),
              ),
              if (menuProvider.isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (menuProvider.menus.isEmpty)
                const SliverFillRemaining(
                  child: Center(child: Text('Menu belum tersedia')),
                )
              else ...[
                SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: TextField(
                  onChanged: (value) => menuProvider.searchMenu(value),
                  decoration: InputDecoration(
                    hintText: 'Cari kopi favoritmu...',
                    prefixIcon: const Icon(Icons.search, color: AppColors.primary),
                    contentPadding: const EdgeInsets.symmetric(vertical: 12),
                    fillColor: AppColors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: 180,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 0.85,
                    ),
                    items: promos.map((promo) {
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          image: DecorationImage(
                            image: NetworkImage(promo['image']!),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                SliverToBoxAdapter(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
                    child: Row(
                      children: categories.map((cat) {
                        bool isSelected = selectedCategory == cat;
                        return GestureDetector(
                          onTap: () => setState(() => selectedCategory = cat),
                          child: Container(
                            margin: const EdgeInsets.only(right: 12),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected ? AppColors.primary : AppColors.white,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: AppColors.primary),
                            ),
                            child: Text(
                              cat,
                              style: AppTextStyles.body.copyWith(
                                color: isSelected ? Colors.white : AppColors.primary,
                                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                      childAspectRatio: 0.75,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => MenuCard(menu: displayedMenus[index]),
                      childCount: displayedMenus.length,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
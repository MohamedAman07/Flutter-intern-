import 'package:flutter/material.dart';
import '../models/dummy_data.dart';
import '../theme/app_theme.dart';
import '../widgets/widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const HyperMartAppBar(),
      body: _buildBody(),
      floatingActionButton: null,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: HyperBottomNav(
        currentIndex: _navIndex,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }

  Widget _buildBody() {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const LocationRow(),
          const SizedBox(height: AppSpacing.sm),
          const HyperSearchBar(),
          const SizedBox(height: AppSpacing.md),
          const BannerCarousel(banners: kBanners),
          const SizedBox(height: AppSpacing.lg),

          SectionHeader(title: 'Categories', onSeeAll: () {}),
          const SizedBox(height: 12),
          const CategoriesRow(categories: kCategories),
          const SizedBox(height: AppSpacing.lg),

          SectionHeader(title: 'Previous Order', onSeeAll: () {}),
          const SizedBox(height: 12),
          PreviousOrderCard(order: kPreviousOrder, onOrderAgain: () {}),
          const SizedBox(height: AppSpacing.lg),

          SectionHeader(title: 'Popular Deals', onSeeAll: () {}),
          const SizedBox(height: 12),
          ProductGrid(products: kPopularDeals),
          const SizedBox(height: AppSpacing.lg),

          SectionHeader(title: 'Featured Products', onSeeAll: () {}),
          const SizedBox(height: 12),
          ProductGrid(products: kFeaturedProducts),

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

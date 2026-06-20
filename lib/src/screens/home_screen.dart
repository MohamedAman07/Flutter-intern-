// lib/src/screens/home_screen.dart
//
// HyperMart Home Screen — wires together every widget and provider.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/dummy_data.dart';
import '../providers/app_provider.dart';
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
      floatingActionButton: const FloatingCartButton(),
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
          // ── Location ──────────────────────────────────────────
          const LocationRow(),
          const SizedBox(height: AppSpacing.sm),

          // ── Search bar ────────────────────────────────────────
          const HyperSearchBar(),
          const SizedBox(height: AppSpacing.md),

          // ── Banner carousel ───────────────────────────────────
          const BannerCarousel(banners: kBanners),
          const SizedBox(height: AppSpacing.lg),

          // ── Categories ────────────────────────────────────────
          SectionHeader(title: 'Categories', onSeeAll: () {}),
          const SizedBox(height: 12),
          const CategoriesRow(categories: kCategories),
          const SizedBox(height: AppSpacing.lg),

          // ── Previous Order ────────────────────────────────────
          SectionHeader(title: 'Previous Order', onSeeAll: () {}),
          const SizedBox(height: 12),
          PreviousOrderCard(
            order: kPreviousOrder,
            onOrderAgain: () {},
          ),
          const SizedBox(height: AppSpacing.lg),

          // ── Popular Deals ─────────────────────────────────────
          SectionHeader(title: 'Popular Deals', onSeeAll: () {}),
          const SizedBox(height: 12),
          ProductGrid(products: kPopularDeals),
          const SizedBox(height: AppSpacing.lg),

          // ── Featured Products ─────────────────────────────────
          SectionHeader(title: 'Featured Products', onSeeAll: () {}),
          const SizedBox(height: 12),
          ProductGrid(products: kFeaturedProducts),

          // ── Bottom padding for FAB ────────────────────────────
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}
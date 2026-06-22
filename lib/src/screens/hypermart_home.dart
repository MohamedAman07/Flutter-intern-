// ============================================================
// hypermart_home.dart
// HyperMart — Static UI with Settings Drawer
//
// HOW TO USE IN YOUR REPO:
//   Place this file at:  lib/src/screens/hypermart_home.dart
//   Then in main.dart:   home: const HyperMartHome()
//
// pubspec.yaml needs:
//   dependencies:
//     flutter_colorpicker: ^1.1.0   (already in your repo)
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

// ─────────────────────────────────────────────────────────────
// THEME STATE  (simple StatefulWidget-level setState, no Provider)
// ─────────────────────────────────────────────────────────────
class _AppTheme {
  Color primaryColor;
  bool isDark;
  double fontSize;
  bool roundedCards;
  Color backgroundColor;
  Color cardColor;
  Color textColor;

  _AppTheme({
    this.primaryColor = const Color(0xFF00B4A6),
    this.isDark = false,
    this.fontSize = 1.0,
    this.roundedCards = true,
    this.backgroundColor = const Color(0xFFF5F7FA),
    this.cardColor = Colors.white,
    this.textColor = const Color(0xFF1A1A2E),
  });

  Color get scaffoldBg => isDark ? const Color(0xFF0F1117) : backgroundColor;

  Color get cardBg => isDark ? const Color(0xFF1A1D23) : cardColor;

  Color get textPrimary => isDark ? Colors.white : textColor;

  Color get textSec =>
      isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);

  Color get divider =>
      isDark ? const Color(0xFF2D3139) : const Color(0xFFE5E7EB);

  Color get chipBg =>
      isDark ? const Color(0xFF252830) : const Color(0xFFF9FAFB);

  double get fs => fontSize;

  double get cardRadius => roundedCards ? 16.0 : 6.0;
}

// ─────────────────────────────────────────────────────────────
// ENTRY POINT  (wrap your MaterialApp here)
// ─────────────────────────────────────────────────────────────
class HyperMartHome extends StatefulWidget {
  const HyperMartHome({super.key});

  @override
  State<HyperMartHome> createState() => _HyperMartHomeState();
}

class _HyperMartHomeState extends State<HyperMartHome> {
  final _theme = _AppTheme();
  int _navIndex = 0;
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  void _update(VoidCallback fn) => setState(fn);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: _theme.isDark ? Brightness.dark : Brightness.light,
        colorSchemeSeed: _theme.primaryColor,
        scaffoldBackgroundColor: _theme.scaffoldBg,
      ),
      home: Scaffold(
        key: _scaffoldKey,

        // ── Hamburger AppBar ────────────────────────────────
        appBar: _buildAppBar(),

        // ── Settings Drawer ─────────────────────────────────
        drawer: _SettingsDrawer(theme: _theme, onUpdate: _update),

        // ── Body ─────────────────────────────────────────────
        body: GestureDetector(
          onTap: () {
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: _navIndex == 0
              ? _HomeBody(theme: _theme)
              : _navIndex == 1
              ? _DealsBody(theme: _theme)
              : _navIndex == 2
              ? _ProductsBody(theme: _theme)
              : _PlaceholderBody(theme: _theme, label: 'Profile'),
        ),

        // ── Bottom Nav ───────────────────────────────────────
        bottomNavigationBar: _BottomNav(
          theme: _theme,
          currentIndex: _navIndex,
          onTap: (i) => setState(() => _navIndex = i),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: _theme.isDark ? const Color(0xFF1A1D23) : Colors.white,
      elevation: 0,
      surfaceTintColor: Colors.transparent,
      // ☰ hamburger — opens drawer
      leading: IconButton(
        icon: Icon(
          Icons.menu_rounded,
          color: _theme.isDark ? Colors.white : const Color(0xFF1A1A2F),
        ),
        onPressed: () => _scaffoldKey.currentState?.openDrawer(),
        tooltip: 'Settings',
      ),
      title: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: 'Hyper',
              style: TextStyle(
                color: const Color(0xFFF97316),
                fontWeight: FontWeight.w900,
                fontSize: 22 * _theme.fs,
              ),
            ),
            TextSpan(
              text: 'Mart',
              style: TextStyle(
                color: _theme.textPrimary,
                fontWeight: FontWeight.w900,
                fontSize: 22 * _theme.fs,
              ),
            ),
          ],
        ),
      ),
      centerTitle: true,
      actions: [
        // Language chip
        Container(
          margin: const EdgeInsets.symmetric(vertical: 10),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            border: Border.all(color: _theme.divider),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Eng',
                style: TextStyle(
                  fontSize: 12 * _theme.fs,
                  color: _theme.textSec,
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 14,
                color: _theme.textSec,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        // Bell
        Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(right: 16, top: 8),
              child: Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5A5A).withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.notifications_outlined,
                  color: Color(0xFFFF5A5A),
                  size: 20,
                ),
              ),
            ),
            Positioned(
              top: 6,
              right: 14,
              child: Container(
                width: 14,
                height: 14,
                decoration: const BoxDecoration(
                  color: Color(0xFFFF5A5A),
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, color: _theme.divider),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// SETTINGS DRAWER
// ─────────────────────────────────────────────────────────────
class _SettingsDrawer extends StatefulWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _SettingsDrawer({required this.theme, required this.onUpdate});

  @override
  State<_SettingsDrawer> createState() => _SettingsDrawerState();
}

class _SettingsDrawerState extends State<_SettingsDrawer> {
  _AppTheme get t => widget.theme;

  // Preset colors
  final _presets = const [
    Color(0xFF00B4A6), // teal (default)
    Color(0xFFF97316), // orange
    Color(0xFF9B59B6), // purple
    Color(0xFF3B82F6), // blue
    Color(0xFF10B981), // green
    Color(0xFFEF4444), // red
    Color(0xFFF59E0B), // amber
    Color(0xFFEC4899), // pink
  ];

  void _openColorPicker(String colorType) {
    Color temp;
    switch (colorType) {
      case 'primary':
        temp = t.primaryColor;
        break;
      case 'background':
        temp = t.backgroundColor;
        break;
      case 'card':
        temp = t.cardColor;
        break;
      case 'text':
        temp = t.textColor;
        break;
      default:
        temp = t.primaryColor;
    }

    showDialog(
      context: context,
      builder: (_) => StatefulBuilder(
        builder: (context, setStateDialog) {
          return AlertDialog(
            backgroundColor: t.cardBg,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(
              'Pick a color',
              style: TextStyle(
                color: t.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            content: SingleChildScrollView(
              child: ColorPicker(
                pickerColor: temp,
                onColorChanged: (c) {
                  setStateDialog(() {
                    temp = c;
                  });
                },
                enableAlpha: false,
                labelTypes: const [],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel', style: TextStyle(color: t.textSec)),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: t.primaryColor,
                ),
                onPressed: () {
                  widget.onUpdate(() {
                    switch (colorType) {
                      case 'primary':
                        t.primaryColor = temp;
                        break;
                      case 'background':
                        t.backgroundColor = temp;
                        break;
                      case 'card':
                        t.cardColor = temp;
                        break;
                      case 'text':
                        t.textColor = temp;
                        break;
                    }
                  });
                  Navigator.pop(context);
                },
                child: const Text(
                  'Apply',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.palette_rounded,
                    color: Colors.white,
                    size: 32,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Theme Settings',
                    style: TextStyle(
                      color: t.textColor,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Customize your app appearance',
                    style: TextStyle(color: t.textColor, fontSize: 13),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── 1. Dark / Light Mode ─────────────────
                    _SectionLabel(label: 'App Mode', theme: t),
                    const SizedBox(height: 10),
                    _ModeToggle(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 24),

                    // ── 2. Primary Color ─────────────────────
                    _SectionLabel(label: 'Primary Color', theme: t),
                    const SizedBox(height: 10),
                    // Preset swatches
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _presets.map((color) {
                        final isSelected = t.primaryColor == color;
                        return GestureDetector(
                          onTap: () =>
                              widget.onUpdate(() => t.primaryColor = color),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? t.textPrimary
                                    : Colors.transparent,
                                width: 2.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: color.withOpacity(0.4),
                                  blurRadius: 6,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: isSelected
                                ? const Icon(
                                    Icons.check_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 12),
                    // Custom color picker for Primary
                    GestureDetector(
                      onTap: () => _openColorPicker('primary'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: t.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.colorize_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Custom primary',
                              style: TextStyle(
                                color: t.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── 3. Background Color ──────────────────
                    _SectionLabel(label: 'Background Color', theme: t),
                    const SizedBox(height: 10),
                    _BackgroundColorPicker(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 12),
                    // Custom color picker for Background
                    GestureDetector(
                      onTap: () => _openColorPicker('background'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: t.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.colorize_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Custom background',
                              style: TextStyle(
                                color: t.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── 4. Card Color ─────────────────────────
                    _SectionLabel(label: 'Card Color', theme: t),
                    const SizedBox(height: 10),
                    _CardColorPicker(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 12),
                    // Custom color picker for Card
                    GestureDetector(
                      onTap: () => _openColorPicker('card'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: t.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.colorize_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Custom card',
                              style: TextStyle(
                                color: t.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── 5. Text Color ─────────────────────────
                    _SectionLabel(label: 'Text Color', theme: t),
                    const SizedBox(height: 10),
                    _TextColorPicker(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 12),
                    // Custom color picker for Text
                    GestureDetector(
                      onTap: () => _openColorPicker('text'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: t.primaryColor),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.colorize_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Custom text',
                              style: TextStyle(
                                color: t.primaryColor,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // ── 6. Font Size ─────────────────────────
                    _SectionLabel(label: 'Font Size', theme: t),
                    const SizedBox(height: 10),
                    _FontSizeRow(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 24),

                    // ── 7. Card Style ────────────────────────
                    _SectionLabel(label: 'Button style', theme: t),
                    const SizedBox(height: 10),
                    _CardStyleToggle(theme: t, onUpdate: widget.onUpdate),
                    const SizedBox(height: 32),

                    // Preview strip
                    _PreviewCard(theme: t),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BackgroundColorPicker extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _BackgroundColorPicker({required this.theme, required this.onUpdate});

  static const _bgPresets = [
    Color(0xFFF5F7FA),
    Color(0xFFFEF3C7),
    Color(0xFFE0F2FE),
    Color(0xFFFCE4EC),
    Color(0xFFE8F5E9),
    Color(0xFFF3E5F5),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _bgPresets.map((color) {
        final isSelected = theme.backgroundColor == color;
        return GestureDetector(
          onTap: () => onUpdate(() => theme.backgroundColor = color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? theme.primaryColor : Colors.grey.shade300,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: isSelected
                ? Icon(
                    Icons.check_rounded,
                    color: theme.primaryColor.computeLuminance() > 0.5
                        ? Colors.black
                        : Colors.white,
                    size: 18,
                  )
                : null,
          ),
        );
      }).toList(),
    );
  }
}

class _CardColorPicker extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _CardColorPicker({required this.theme, required this.onUpdate});

  static const _cardPresets = [
    Colors.white,
    Color(0xFFFEF3C7),
    Color(0xFFE0F2FE),
    Color(0xFFFCE4EC),
    Color(0xFFE8F5E9),
    Color(0xFFF3E5F5),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _cardPresets.map((color) {
        final isSelected = theme.cardColor == color;
        return GestureDetector(
          onTap: () => onUpdate(() => theme.cardColor = color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? theme.primaryColor : Colors.grey.shade300,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: isSelected
                ? Icon(
                    Icons.check_rounded,
                    color: color.computeLuminance() > 0.5
                        ? Colors.black
                        : Colors.white,
                    size: 18,
                  )
                : null,
          ),
        );
      }).toList(),
    );
  }
}

class _TextColorPicker extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _TextColorPicker({required this.theme, required this.onUpdate});

  static const _textPresets = [
    Color(0xFF1A1A2E),
    Color(0xFF4A1942),
    Color(0xFF1B3A4B),
    Color(0xFF2D1B69),
    Color(0xFF5B2C2C),
    Color(0xFF1B4D3E),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: _textPresets.map((color) {
        final isSelected = theme.textColor == color;
        return GestureDetector(
          onTap: () => onUpdate(() => theme.textColor = color),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? theme.primaryColor : Colors.grey.shade300,
                width: 2.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 4,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: isSelected
                ? Icon(
                    Icons.check_rounded,
                    color: color.computeLuminance() > 0.5
                        ? Colors.black
                        : Colors.white,
                    size: 18,
                  )
                : null,
          ),
        );
      }).toList(),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String label;
  final _AppTheme theme;

  const _SectionLabel({required this.label, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: TextStyle(
        color: Colors.black,
        fontSize: 14,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _ModeToggle extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _ModeToggle({required this.theme, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _ModeChip(
          label: 'Light',
          icon: Icons.light_mode_rounded,
          selected: !theme.isDark,
          theme: theme,
          onTap: () => onUpdate(() => theme.isDark = false),
        ),
        const SizedBox(width: 10),
        _ModeChip(
          label: 'Dark',
          icon: Icons.dark_mode_rounded,
          selected: theme.isDark,
          theme: theme,
          onTap: () => onUpdate(() => theme.isDark = true),
        ),
      ],
    );
  }
}

class _ModeChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final _AppTheme theme;
  final VoidCallback onTap;

  const _ModeChip({
    required this.label,
    required this.icon,
    required this.selected,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.primaryColor : theme.chipBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? theme.primaryColor : theme.divider,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 16,
              color: selected ? Colors.white : theme.textSec,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : theme.textSec,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FontSizeRow extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _FontSizeRow({required this.theme, required this.onUpdate});

  static const _options = [('Small', 0.85), ('Normal', 1.0), ('Large', 1.15)];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: _options.map((opt) {
        final selected = theme.fontSize == opt.$2;
        return Padding(
          padding: const EdgeInsets.only(right: 10),
          child: GestureDetector(
            onTap: () => onUpdate(() => theme.fontSize = opt.$2),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: selected ? theme.primaryColor : theme.chipBg,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: selected ? theme.primaryColor : theme.divider,
                ),
              ),
              child: Text(
                opt.$1,
                style: TextStyle(
                  color: selected ? Colors.white : theme.textSec,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _CardStyleToggle extends StatelessWidget {
  final _AppTheme theme;
  final void Function(VoidCallback) onUpdate;

  const _CardStyleToggle({required this.theme, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _CardStyleChip(
          label: 'Rounded',
          radius: 14,
          selected: theme.roundedCards,
          theme: theme,
          onTap: () => onUpdate(() => theme.roundedCards = true),
        ),
        const SizedBox(width: 10),
        _CardStyleChip(
          label: 'Sharp',
          radius: 4,
          selected: !theme.roundedCards,
          theme: theme,
          onTap: () => onUpdate(() => theme.roundedCards = false),
        ),
      ],
    );
  }
}

class _CardStyleChip extends StatelessWidget {
  final String label;
  final double radius;
  final bool selected;
  final _AppTheme theme;
  final VoidCallback onTap;

  const _CardStyleChip({
    required this.label,
    required this.radius,
    required this.selected,
    required this.theme,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? theme.primaryColor : theme.chipBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? theme.primaryColor : theme.divider,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                color: selected
                    ? Colors.white.withOpacity(0.3)
                    : theme.primaryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(
                  color: selected ? Colors.white : theme.primaryColor,
                  width: 1.5,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: selected ? Colors.white : theme.textSec,
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Mini preview of what the card + color looks like
class _PreviewCard extends StatelessWidget {
  final _AppTheme theme;

  const _PreviewCard({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Preview',
          style: TextStyle(
            color: theme.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.cardBg,
            borderRadius: BorderRadius.circular(theme.cardRadius),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.07),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(theme.cardRadius * 0.6),
                ),
                child: Center(
                  child: Text('🍓', style: TextStyle(fontSize: 26 * theme.fs)),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Strawberries',
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 14 * theme.fs,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '₹ 10',
                      style: TextStyle(
                        color: theme.textSec,
                        fontSize: 12 * theme.fs,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(
                    theme.roundedCards ? 20 : 4,
                  ),
                ),
                child: Text(
                  'Add',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12 * theme.fs,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────
// SCREEN 1 — HOME BODY
// ─────────────────────────────────────────────────────────────
class _HomeBody extends StatelessWidget {
  final _AppTheme theme;

  const _HomeBody({required this.theme});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Location
            _LocationRow(theme: theme),
            const SizedBox(height: 8),
            // Search
            _SearchBar(theme: theme),
            const SizedBox(height: 16),
            // Banner
            _BannerCarousel(theme: theme),
            const SizedBox(height: 20),
            // Categories
            _SectionHeader(title: 'Categories', theme: theme),
            const SizedBox(height: 12),
            _CategoriesRow(theme: theme),
            const SizedBox(height: 20),
            // Previous Order
            _SectionHeader(title: 'Previous Order', theme: theme),
            const SizedBox(height: 12),
            _PreviousOrderCard(theme: theme),
            const SizedBox(height: 20),
            // Popular Deals
            _SectionHeader(title: 'Popular Deals', theme: theme),
            const SizedBox(height: 12),
            _ProductGrid(theme: theme, products: _kPopularDeals),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// SCREEN 2 — DEALS BODY
// ─────────────────────────────────────────────────────────────
class _DealsBody extends StatelessWidget {
  final _AppTheme theme;

  const _DealsBody({required this.theme});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _PreviousOrderCard(theme: theme),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Popular Deals', theme: theme),
          const SizedBox(height: 12),
          _ProductGrid(theme: theme, products: _kPopularDeals),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// SCREEN 3 — PRODUCTS BODY
// ─────────────────────────────────────────────────────────────
class _ProductsBody extends StatelessWidget {
  final _AppTheme theme;

  const _ProductsBody({required this.theme});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          _ProductGrid(theme: theme, products: _kFeaturedProducts),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Top Brands', theme: theme),
          const SizedBox(height: 12),
          _BrandsRow(theme: theme),
          const SizedBox(height: 20),
          _SectionHeader(title: 'Exclusive Beauty Deals', theme: theme),
          const SizedBox(height: 12),
          _BeautyBrandsGrid(theme: theme),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

class _PlaceholderBody extends StatelessWidget {
  final _AppTheme theme;
  final String label;

  const _PlaceholderBody({required this.theme, required this.label});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        label,
        style: TextStyle(
          color: theme.textSec,
          fontSize: 18 * theme.fs,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// SHARED WIDGETS (themed)
// ─────────────────────────────────────────────────────────────

class _LocationRow extends StatelessWidget {
  final _AppTheme theme;

  const _LocationRow({required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          Icon(Icons.location_on_rounded, color: theme.primaryColor, size: 16),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Bengaluru',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13 * theme.fs,
                  color: theme.textPrimary,
                ),
              ),
              Text(
                'BTM Layout, 500628',
                style: TextStyle(color: theme.textSec, fontSize: 11 * theme.fs),
              ),
            ],
          ),
          const Spacer(),
          Icon(Icons.chevron_right_rounded, color: theme.textSec),
        ],
      ),
    );
  }
}

class _SearchBar extends StatefulWidget {
  final _AppTheme theme;

  const _SearchBar({required this.theme});

  @override
  State<_SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<_SearchBar> {
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: widget.theme.cardBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search_rounded, color: widget.theme.textSec, size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                focusNode: _focusNode,
                onTap: () {
                  _focusNode.requestFocus();
                },
                onSubmitted: (_) {
                  _focusNode.unfocus();
                },
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: 'Search Anything...',
                  hintStyle: TextStyle(
                    color: widget.theme.textSec,
                    fontSize: 14 * widget.theme.fs,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            Container(width: 1, height: 24, color: widget.theme.divider),
            const SizedBox(width: 12),
            Icon(Icons.mic_rounded, color: widget.theme.primaryColor, size: 22),
            const SizedBox(width: 14),
          ],
        ),
      ),
    );
  }
}

// ── Banner ────────────────────────────────────────────────────
class _BannerCarousel extends StatefulWidget {
  final _AppTheme theme;

  const _BannerCarousel({required this.theme});

  @override
  State<_BannerCarousel> createState() => _BannerCarouselState();
}

class _BannerCarouselState extends State<_BannerCarousel> {
  int _current = 0;
  final _ctrl = PageController();

  static const _banners = [
    (
      title: 'Happy Weekend',
      sub: '*for All Menus',
      discount: '25% OFF',
      bg: 0xFFE8F8F5,
      emoji: '🛒',
    ),
    (
      title: 'Flash Sale',
      sub: '*Selected Items',
      discount: '40% OFF',
      bg: 0xFFFFF3E0,
      emoji: '⚡',
    ),
    (
      title: 'New Arrivals',
      sub: '*Premium Brands',
      discount: '15% OFF',
      bg: 0xFFF3E5F5,
      emoji: '🌟',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    return Column(
      children: [
        SizedBox(
          height: 148,
          child: PageView.builder(
            controller: _ctrl,
            onPageChanged: (i) => setState(() => _current = i),
            itemCount: _banners.length,
            itemBuilder: (_, i) {
              final b = _banners[i];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Color(b.bg),
                  borderRadius: BorderRadius.circular(t.cardRadius),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              b.title,
                              style: TextStyle(
                                color: t.textPrimary,
                                fontSize: 13 * t.fs,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              b.discount,
                              style: TextStyle(
                                color: t.textPrimary,
                                fontSize: 30 * t.fs,
                                fontWeight: FontWeight.w900,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              b.sub,
                              style: TextStyle(
                                color: t.textSec,
                                fontSize: 11 * t.fs,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: t.primaryColor.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            b.emoji,
                            style: TextStyle(fontSize: 32 * t.fs),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_banners.length, (i) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: i == _current ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: i == _current ? t.primaryColor : t.divider,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}

// ── Section Header ────────────────────────────────────────────
class _SectionHeader extends StatelessWidget {
  final String title;
  final _AppTheme theme;

  const _SectionHeader({required this.title, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 17 * theme.fs,
              fontWeight: FontWeight.w700,
              color: theme.textPrimary,
            ),
          ),
          const Spacer(),
          Icon(Icons.chevron_right_rounded, color: theme.textSec),
        ],
      ),
    );
  }
}

// ── Categories ────────────────────────────────────────────────
class _CategoriesRow extends StatelessWidget {
  final _AppTheme theme;

  const _CategoriesRow({required this.theme});

  static const _cats = [
    (name: 'Groceries', icon: Icons.eco_rounded, color: 0xFF00B4A6),
    (name: 'Appliances', icon: Icons.kitchen_rounded, color: 0xFF3B82F6),
    (name: 'Fashion', icon: Icons.checkroom_rounded, color: 0xFF9B59B6),
    (name: 'Furniture', icon: Icons.chair_rounded, color: 0xFFF97316),
    (
      name: 'Beauty',
      icon: Icons.face_retouching_natural_rounded,
      color: 0xFFFF5A5A,
    ),
    (name: 'Electronics', icon: Icons.devices_rounded, color: 0xFF10B981),
  ];

  @override
  Widget build(BuildContext context) {
    final t = theme;
    return SizedBox(
      height: 90,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _cats.length,
        itemBuilder: (_, i) {
          final cat = _cats[i];
          final color = Color(cat.color);
          return Container(
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(t.cardRadius * 0.875),
                    boxShadow: [
                      BoxShadow(
                        color: color.withOpacity(0.35),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(cat.icon, color: Colors.white, size: 28),
                ),
                const SizedBox(height: 6),
                Text(
                  cat.name,
                  style: TextStyle(
                    fontSize: 11 * t.fs,
                    fontWeight: FontWeight.w500,
                    color: t.textPrimary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ── Previous Order Card ───────────────────────────────────────
class _PreviousOrderCard extends StatelessWidget {
  final _AppTheme theme;

  const _PreviousOrderCard({required this.theme});

  @override
  Widget build(BuildContext context) {
    final t = theme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.cardBg,
        borderRadius: BorderRadius.circular(t.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: t.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'Delivered',
                    style: TextStyle(
                      color: t.primaryColor,
                      fontSize: 11 * t.fs,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'On Wed, 27 Jul 2022',
                  style: TextStyle(color: t.textSec, fontSize: 11 * t.fs),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    ...['🥑', '🍲', '🍹'].map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(right: 4),
                        child: Text(e, style: TextStyle(fontSize: 22 * t.fs)),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: t.chipBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '+5 More',
                        style: TextStyle(fontSize: 10 * t.fs, color: t.textSec),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Order ID : #28292999',
                  style: TextStyle(color: t.textSec, fontSize: 11 * t.fs),
                ),
                const SizedBox(height: 2),
                Text(
                  'Final Total : ₹ 123',
                  style: TextStyle(
                    fontSize: 13 * t.fs,
                    fontWeight: FontWeight.w700,
                    color: t.textPrimary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ElevatedButton(
            onPressed: null,
            style: ElevatedButton.styleFrom(
              backgroundColor: t.primaryColor,
              disabledBackgroundColor: t.primaryColor,
              foregroundColor: Colors.white,
              disabledForegroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(t.roundedCards ? 10 : 4),
              ),
              elevation: 0,
            ),
            child: Text(
              'Order Again',
              style: TextStyle(
                fontSize: 12 * t.fs,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Product data ──────────────────────────────────────────────
class _Prod {
  final String name;
  final double price;
  final double rating;
  final String emoji;
  final double? discount;

  const _Prod(this.name, this.price, this.rating, this.emoji, {this.discount});
}

const _kPopularDeals = [
  _Prod('Strawberries', 10, 4.8, '🍓', discount: 5),
  _Prod('Fried Chips', 12, 4.8, '🥔'),
  _Prod('Modern Chair', 3599, 4.8, '🪑'),
  _Prod('LG Washing Machine', 45999, 4.8, '🫧'),
];

const _kFeaturedProducts = [
  _Prod('Fresh Avocado', 45, 4.7, '🥑', discount: 10),
  _Prod('Orange Juice', 85, 4.6, '🍊'),
  _Prod('Aloe Vera Gel', 299, 4.9, '🌿'),
  _Prod('Smart Watch', 8999, 4.5, '⌚', discount: 20),
];

// ── Product Grid ──────────────────────────────────────────────
class _ProductGrid extends StatelessWidget {
  final _AppTheme theme;
  final List<_Prod> products;

  const _ProductGrid({required this.theme, required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.76,
      ),
      itemCount: products.length,
      itemBuilder: (_, i) => _ProductCard(theme: theme, product: products[i]),
    );
  }
}

class _ProductCard extends StatefulWidget {
  final _AppTheme theme;
  final _Prod product;

  const _ProductCard({required this.theme, required this.product});

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<_ProductCard> {
  int _qty = 0;

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    final p = widget.product;
    final price = p.price % 1 == 0
        ? p.price.toInt().toString()
        : p.price.toString();

    return Container(
      decoration: BoxDecoration(
        color: t.cardBg,
        borderRadius: BorderRadius.circular(t.cardRadius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: t.chipBg,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(t.cardRadius),
                    ),
                  ),
                  child: Center(
                    child: Text(p.emoji, style: TextStyle(fontSize: 52 * t.fs)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p.name,
                      style: TextStyle(
                        fontSize: 13 * t.fs,
                        fontWeight: FontWeight.w600,
                        color: t.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          '₹ $price',
                          style: TextStyle(
                            fontSize: 14 * t.fs,
                            fontWeight: FontWeight.w700,
                            color: t.textPrimary,
                          ),
                        ),
                        const Spacer(),
                        const Icon(
                          Icons.star_rounded,
                          color: Color(0xFFFBBF24),
                          size: 14,
                        ),
                        const SizedBox(width: 2),
                        Text(
                          '${p.rating}',
                          style: TextStyle(
                            fontSize: 11 * t.fs,
                            color: t.textSec,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _qty == 0
                        ? GestureDetector(
                            onTap: () => setState(() => _qty = 1),
                            child: Container(
                              height: 32,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: t.primaryColor,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(
                                  t.roundedCards ? 8 : 3,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Add to cart',
                                  style: TextStyle(
                                    color: t.primaryColor,
                                    fontSize: 12 * t.fs,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              GestureDetector(
                                onTap: () => setState(
                                  () => _qty = (_qty - 1).clamp(0, 99),
                                ),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFF5A5A),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.remove_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                              Text(
                                '$_qty',
                                style: TextStyle(
                                  fontSize: 15 * t.fs,
                                  fontWeight: FontWeight.w700,
                                  color: t.textPrimary,
                                ),
                              ),
                              GestureDetector(
                                onTap: () => setState(() => _qty++),
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: t.primaryColor,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.add_rounded,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ],
                ),
              ),
            ],
          ),
          // Wishlist
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              width: 28,
              height: 28,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_border_rounded,
                size: 16,
                color: Color(0xFFFF5A5A),
              ),
            ),
          ),
          // Discount badge
          if (p.discount != null)
            Positioned(
              top: 0,
              left: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5A5A),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(t.cardRadius),
                    bottomRight: const Radius.circular(8),
                  ),
                ),
                child: Text(
                  '${p.discount!.toInt()}% OFF',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10 * t.fs,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ── Brands Row ────────────────────────────────────────────────
class _BrandsRow extends StatelessWidget {
  final _AppTheme theme;

  const _BrandsRow({required this.theme});

  static const _brands = ['HOLLISTER', 'CHANEL', 'PRADA', 'GUCCI'];

  @override
  Widget build(BuildContext context) {
    final t = theme;
    return SizedBox(
      height: 54,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _brands.length,
        itemBuilder: (_, i) => Container(
          margin: const EdgeInsets.only(right: 12),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          decoration: BoxDecoration(
            color: t.cardBg,
            borderRadius: BorderRadius.circular(t.cardRadius * 0.75),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            _brands[i],
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 12 * t.fs,
              color: t.textPrimary,
              letterSpacing: 0.5,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Beauty Brands Grid ────────────────────────────────────────
class _BeautyBrandsGrid extends StatelessWidget {
  final _AppTheme theme;

  const _BeautyBrandsGrid({required this.theme});

  static const _beauty = [
    (name: 'REVLON', discount: '10%'),
    (name: 'LAKMÉ', discount: '20%'),
    (name: 'GARNIER', discount: '15%'),
    (name: 'MAYBELLINE', discount: '5%'),
    (name: 'CLINIQUE', discount: '10%'),
    (name: 'SUGAR', discount: '60%'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = theme;
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 1,
      ),
      itemCount: _beauty.length,
      itemBuilder: (_, i) {
        final b = _beauty[i];
        return Container(
          decoration: BoxDecoration(
            color: t.cardBg,
            borderRadius: BorderRadius.circular(t.cardRadius * 0.75),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                b.name,
                style: TextStyle(
                  fontSize: 11 * t.fs,
                  fontWeight: FontWeight.w700,
                  color: t.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: t.primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    'Upto\n${b.discount}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9 * t.fs,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Floating Cart ─────────────────────────────────────────────
class _FloatingCart extends StatelessWidget {
  final _AppTheme theme;

  const _FloatingCart({required this.theme});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: () {},
      backgroundColor: const Color(0xFFF97316),
      elevation: 6,
      child: const Icon(
        Icons.shopping_cart_rounded,
        color: Colors.white,
        size: 26,
      ),
    );
  }
}

// ── Bottom Nav ────────────────────────────────────────────────
class _BottomNav extends StatelessWidget {
  final _AppTheme theme;
  final int currentIndex;
  final ValueChanged<int> onTap;

  const _BottomNav({
    required this.theme,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (icon: Icons.home_rounded, label: 'Home'),
    (icon: Icons.local_offer_rounded, label: 'Deals'),
    (icon: Icons.grid_view_rounded, label: 'Products'),
    (icon: Icons.person_outline_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    final t = theme;
    return BottomAppBar(
      color: t.cardBg,
      elevation: 12,
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: SizedBox(
        height: 56,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (int i = 0; i < _items.length; i++) ...[
              if (i == 2)
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF97316),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.shopping_cart_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              GestureDetector(
                onTap: () => onTap(i),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      _items[i].icon,
                      color: currentIndex == i ? t.primaryColor : t.textSec,
                      size: 24,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _items[i].label,
                      style: TextStyle(
                        fontSize: 10 * t.fs,
                        color: currentIndex == i ? t.primaryColor : t.textSec,
                        fontWeight: currentIndex == i
                            ? FontWeight.w600
                            : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

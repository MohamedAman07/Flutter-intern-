import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ui_customizer_provider.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

class UICustomizerSettings extends StatelessWidget {
  const UICustomizerSettings({super.key});

  static const List<String> fonts = [
    'Roboto',
    'OpenSans',
    'Lato',
    'Montserrat',
    'Poppins',
    'Raleway',
    'PlayfairDisplay',
    'Nunito',
    'Oswald',
    'Quicksand',
    'WorkSans',
    'Inter',
    'Manrope',
    'Outfit',
    'Jost',
    'Barlow',
    'Cabin',
    'Figtree',
    'PlusJakartaSans',
    'PublicSans',
    'Sora',
    'TiltNeon',
    'Urbanist',
    'AbrilFatface',
    'AlfaSlabOne',
    'Anton',
    'BebasNeue',
    'BodoniModa',
    'Cinzel',
    'Comfortaa',
    'CormorantGaramond',
    'CrimsonPro',
    'DM Serif Display',
    'DancingScript',
    'DM Sans',
    'EB Garamond',
    'Eczar',
    'FiraSans',
    'FjallaOne',
    'Fraunces',
    'Gloock',
    'IBM Plex Sans',
    'Inconsolata',
    'JosefinSans',
    'Kanit',
    'LibreBaskerville',
    'Lora',
    'Merriweather',
    'Mulish',
    'NotoSans',
    'NotoSerif',
    'NunitoSans',
    'PlaypenSans',
    'Prata',
    'PTSans',
    'PTSerif',
    'RedHatDisplay',
    'RobotoSlab',
    'RobotoMono',
    'Rubik',
    'Satisfy',
    'SourceSans3',
    'SpaceGrotesk',
    'SplineSans',
    'Tajawal',
    'Tektur',
    'TitilliumWeb',
    'Unbounded',

    // System fonts (Android/iOS)
    'sans-serif',
    'sans-serif-light',
    'sans-serif-thin',
    'sans-serif-condensed',
    'sans-serif-medium',
    'serif',
    'monospace',
  ];
  static final List<Color> colors = [
    Colors.red,
    Colors.redAccent,
    Colors.pink,
    Colors.pinkAccent,
    Colors.purple,
    Colors.purpleAccent,
    Colors.deepPurple,
    Colors.deepPurpleAccent,
    Colors.indigo,
    Colors.indigoAccent,
    Colors.blue,
    Colors.blueAccent,
    Colors.lightBlue,
    Colors.lightBlueAccent,
    Colors.cyan,
    Colors.cyanAccent,
    Colors.teal,
    Colors.tealAccent,
    Colors.green,
    Colors.greenAccent,
    Colors.lightGreen,
    Colors.lightGreenAccent,
    Colors.lime,
    Colors.limeAccent,
    Colors.yellow,
    Colors.yellowAccent,
    Colors.amber,
    Colors.amberAccent,
    Colors.orange,
    Colors.orangeAccent,
    Colors.deepOrange,
    Colors.deepOrangeAccent,
    Colors.brown,
    Colors.grey,
    Colors.blueGrey,

    // Basic colors
    Colors.white,
    Colors.black,
    Colors.transparent,
  ];

  @override
  Widget build(BuildContext context) {
    return Consumer<UICustomizerProvider>(
      builder: (context, provider, child) {
        final model = provider.model;
        return Scaffold(
          appBar: AppBar(title: const Text('UI Customizer')),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Font Family',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: model.fontFamily,
                  items: fonts.map((font) {
                    return DropdownMenuItem(value: font, child: Text(font));
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      provider.setFontFamily(value);
                    }
                  },
                ),
                const SizedBox(height: 25),
                const Text(
                  'Background Color',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                _colorSelector(
                  selectedColor: model.backgroundColor,
                  onSelected: provider.setBackgroundColor,
                ),
                const SizedBox(height: 25),
                const Text(
                  'Card Color',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _colorSelector(
                  selectedColor: model.cardColor,
                  onSelected: provider.setCardColor,
                ),
                const SizedBox(height: 25),
                const Text(
                  'Button Color',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _colorSelector(
                  selectedColor: model.buttonColor,
                  onSelected: provider.setButtonColor,
                ),
                const SizedBox(height: 25),
                const Text(
                  'Text Color',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                _colorSelector(
                  selectedColor: model.textColor,
                  onSelected: provider.setTextColor,
                ),
                const SizedBox(height: 25),
                SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: model.isDarkMode,
                  onChanged: provider.setDarkMode,
                ),
                const SizedBox(height: 25),
                const Text(
                  'Border Radius',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Slider(
                  min: 0,
                  max: 50,
                  value: model.borderRadius,
                  onChanged: (value) {
                    provider.setBorderRadius(value);
                  },
                ),
                Text(model.borderRadius.toStringAsFixed(0)),

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      provider.reset();
                    },
                    child: const Text('Reset Settings'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _colorSelector({
    required Color selectedColor,
    required Function(Color) onSelected,
  }) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: colors.map((color) {
        final isSelected = selectedColor.value == color.value;
        return GestureDetector(
          onTap: () {
            onSelected(color);
          },
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(
                width: isSelected ? 3 : 1,
                color: isSelected ? Colors.black : Colors.grey,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

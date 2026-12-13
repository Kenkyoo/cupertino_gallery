import 'package:cupertino_ui/cupertino_ui.dart';

/// Colores base de Catppuccin (Mocha = oscuro, Latte = claro).
class CatppuccinPalette {
  const CatppuccinPalette({
    required this.base,
    required this.mantle,
    required this.crust,
    required this.card,
    required this.highlight,
    required this.text,
  });

  final Color base; // fondo de pantalla
  final Color mantle; // barras de navegación y pestañas
  final Color crust; // bloques de código
  final Color card; // filas y grupos de listas
  final Color highlight; // elemento seleccionado
  final Color text;

  static const CatppuccinPalette mocha = CatppuccinPalette(
    base: Color(0xFF1E1E2E),
    mantle: Color(0xFF181825),
    crust: Color(0xFF11111B),
    card: Color(0xFF313244),
    highlight: Color(0xFF45475A),
    text: Color(0xFFCDD6F4),
  );

  static const CatppuccinPalette latte = CatppuccinPalette(
    base: Color(0xFFEFF1F5),
    mantle: Color(0xFFE6E9EF),
    crust: Color(0xFFDCE0E8),
    card: Color(0xFFE6E9EF),
    highlight: Color(0xFFCCD0DA),
    text: Color(0xFF4C4F69),
  );

  static CatppuccinPalette forBrightness(Brightness brightness) =>
      brightness == Brightness.dark ? mocha : latte;

  static CatppuccinPalette of(BuildContext context) =>
      forBrightness(CupertinoTheme.brightnessOf(context));
}
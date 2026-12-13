import 'package:cupertino_ui/cupertino_ui.dart';

class AccentOption {
  const AccentOption(this.name, this.light, this.dark);

  final String name;
  final Color light;
  final Color dark;

  Color resolve(Brightness brightness) =>
      brightness == Brightness.dark ? dark : light;
}

const List<AccentOption> accentOptions = <AccentOption>[
  AccentOption('iOS Blue', Color(0xFF007AFF), Color(0xFF0A84FF)),
  AccentOption('Mauve', Color(0xFF8839EF), Color(0xFFCBA6F7)),
  AccentOption('Blue', Color(0xFF1E66F5), Color(0xFF89B4FA)),
  AccentOption('Green', Color(0xFF40A02B), Color(0xFFA6E3A1)),
  AccentOption('Peach', Color(0xFFFE640B), Color(0xFFFAB387)),
  AccentOption('Pink', Color(0xFFEA76CB), Color(0xFFF5C2E7)),
  AccentOption('Red', Color(0xFFD20F39), Color(0xFFF38BA8)),
];
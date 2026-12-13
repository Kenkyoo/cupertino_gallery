import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'catppuccin.dart';
import 'accent_colors.dart';
import 'gallery_home.dart';

void main() {
  runApp(const CupertinoGalleryApp());
}

class CupertinoGalleryApp extends StatefulWidget {
  const CupertinoGalleryApp({super.key});

  @override
  State<CupertinoGalleryApp> createState() => _CupertinoGalleryAppState();
}

class _CupertinoGalleryAppState extends State<CupertinoGalleryApp> {
  static const _kDarkMode = 'isDarkMode';
  static const _kTextSize = 'textSize';
  static const _kAccent = 'accentIndex';

  SharedPreferences? _prefs;
  late bool _isDarkMode;
  double _textSize = 1.0;
  int _accentIndex = 0;

  @override
  void initState() {
    super.initState();
    _isDarkMode =
        WidgetsBinding.instance.platformDispatcher.platformBrightness ==
        Brightness.dark;
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _prefs = prefs;
        _isDarkMode = prefs.getBool(_kDarkMode) ?? _isDarkMode;
        _textSize = prefs.getDouble(_kTextSize) ?? _textSize;
        final index = prefs.getInt(_kAccent) ?? 0;
        _accentIndex = index.clamp(0, accentOptions.length - 1);
      });
    } catch (_) {
      // Sin persistencia disponible (p. ej. en tests): se usan los defaults.
    }
  }

  void _handleThemeChange(bool isDarkMode) {
    setState(() => _isDarkMode = isDarkMode);
    _prefs?.setBool(_kDarkMode, isDarkMode);
  }

  void _handleTextSizeChange(double newTextSize) {
    setState(() => _textSize = newTextSize);
    _prefs?.setDouble(_kTextSize, newTextSize);
  }

  void _handleAccentChange(int index) {
    setState(() => _accentIndex = index);
    _prefs?.setInt(_kAccent, index);
  }

  @override
  Widget build(BuildContext context) {
    final brightness = _isDarkMode ? Brightness.dark : Brightness.light;
    final accent = accentOptions[_accentIndex].resolve(brightness);
    final palette = CatppuccinPalette.forBrightness(brightness);

    final baseTheme = CupertinoThemeData(
      brightness: brightness,
      primaryColor: accent,
      scaffoldBackgroundColor: palette.base,
      barBackgroundColor: palette.mantle,
    );
    final textTheme = baseTheme.textTheme.copyWith(
      textStyle: baseTheme.textTheme.textStyle.copyWith(
        fontSize: 14 * _textSize,
        color: palette.text,
      ),
      actionTextStyle: baseTheme.textTheme.actionTextStyle.copyWith(
        fontSize: 14 * _textSize,
      ),
      tabLabelTextStyle: baseTheme.textTheme.tabLabelTextStyle.copyWith(
        fontSize: 10 * _textSize,
      ),
      navTitleTextStyle: baseTheme.textTheme.navTitleTextStyle.copyWith(
        fontSize: 17 * _textSize,
        color: palette.text,
      ),
      navLargeTitleTextStyle: baseTheme.textTheme.navLargeTitleTextStyle
          .copyWith(fontSize: 34 * _textSize, color: palette.text),
      navActionTextStyle: baseTheme.textTheme.navActionTextStyle.copyWith(
        fontSize: 17 * _textSize,
      ),
      pickerTextStyle: baseTheme.textTheme.pickerTextStyle.copyWith(
        fontSize: 21 * _textSize,
        color: palette.text,
      ),
      dateTimePickerTextStyle: baseTheme.textTheme.dateTimePickerTextStyle
          .copyWith(fontSize: 21 * _textSize, color: palette.text),
    );

    return CupertinoApp(
      title: 'Cupertino Gallery',
      theme: baseTheme.copyWith(textTheme: textTheme),
      home: GalleryHome(
        onThemeChange: _handleThemeChange,
        isDarkMode: _isDarkMode,
        onTextSizeChange: _handleTextSizeChange,
        textSize: _textSize,
        onAccentChange: _handleAccentChange,
        accentIndex: _accentIndex,
      ),
    );
  }
}
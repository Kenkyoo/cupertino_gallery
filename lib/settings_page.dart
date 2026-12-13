import 'package:cupertino_ui/cupertino_ui.dart';

import 'accent_colors.dart';
import 'catppuccin.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({
    super.key,
    required this.onThemeChange,
    required this.isDarkMode,
    required this.onTextSizeChange,
    required this.textSize,
    required this.onAccentChange,
    required this.accentIndex,
  });

  final ValueChanged<bool> onThemeChange;
  final bool isDarkMode;
  final ValueChanged<double> onTextSizeChange;
  final double textSize;
  final ValueChanged<int> onAccentChange;
  final int accentIndex;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late bool isDarkMode;
  late double _textSize;

  @override
  void initState() {
    super.initState();
    isDarkMode = widget.isDarkMode;
    _textSize = widget.textSize;
  }

  @override
  void didUpdateWidget(SettingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isDarkMode != oldWidget.isDarkMode) {
      isDarkMode = widget.isDarkMode;
    }
    if (widget.textSize != oldWidget.textSize) {
      _textSize = widget.textSize;
    }
  }

  @override
  Widget build(BuildContext context) {
    final brightness = CupertinoTheme.brightnessOf(context);
    final palette = CatppuccinPalette.of(context);

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text('Settings')),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CupertinoListSection(
                backgroundColor: palette.base,
                header: const Text('Appearance'),
                children: [
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Dark Mode'),
                    trailing: CupertinoSwitch(
                      value: isDarkMode,
                      onChanged: (isActive) {
                        setState(() => isDarkMode = isActive);
                        widget.onThemeChange(isActive);
                      },
                    ),
                  ),
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Accent Color'),
                    additionalInfo: Text(accentOptions[widget.accentIndex].name),
                  ),
                  ColoredBox(
                    color: palette.card,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          for (var i = 0; i < accentOptions.length; i++)
                            _AccentSwatch(
                              label: accentOptions[i].name,
                              color: accentOptions[i].resolve(brightness),
                              selected: i == widget.accentIndex,
                              onTap: () => widget.onAccentChange(i),
                            ),
                        ],
                      ),
                    ),
                  ),
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Text Size'),
                    trailing: Text('${(_textSize * 100).toStringAsFixed(0)}%'),
                  ),
                  ColoredBox(
                    color: palette.card,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: CupertinoSlider(
                        value: _textSize,
                        min: 0.5,
                        max: 1.5,
                        onChanged: (value) {
                          setState(() => _textSize = value);
                          widget.onTextSizeChange(value);
                        },
                      ),
                    ),
                  ),
                ],
              ),
              CupertinoListSection(
                backgroundColor: palette.base,
                header: const Text('General'),
                children: [
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('About'),
                    trailing: const Icon(CupertinoIcons.forward),
                    onTap: () {},
                  ),
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Privacy'),
                    trailing: const Icon(CupertinoIcons.forward),
                    onTap: () {},
                  ),
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Help'),
                    trailing: const Icon(CupertinoIcons.forward),
                    onTap: () {},
                  ),
                  CupertinoListTile(
                    backgroundColor: palette.card,
                    title: const Text('Reset Settings'),
                    trailing: const Icon(CupertinoIcons.forward),
                    onTap: () {
                      showCupertinoDialog<void>(
                        context: context,
                        builder: (context) => CupertinoAlertDialog(
                          title: const Text('Reset Settings'),
                          content: const Text(
                            'Are you sure you want to reset all settings?',
                          ),
                          actions: <CupertinoDialogAction>[
                            CupertinoDialogAction(
                              child: const Text('Cancel'),
                              onPressed: () => Navigator.pop(context),
                            ),
                            CupertinoDialogAction(
                              isDestructiveAction: true,
                              child: const Text('Reset'),
                              onPressed: () {
                                setState(() {
                                  isDarkMode = false;
                                  _textSize = 1.0;
                                });
                                widget.onThemeChange(false);
                                widget.onTextSizeChange(1.0);
                                widget.onAccentChange(0);
                                Navigator.pop(context);
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccentSwatch extends StatelessWidget {
  const _AccentSwatch({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final checkColor = color.computeLuminance() > 0.5
        ? CupertinoColors.black
        : CupertinoColors.white;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? CatppuccinPalette.of(context).text
                  : const Color(0x00000000),
              width: 3,
            ),
          ),
          child: selected
              ? Icon(CupertinoIcons.checkmark, size: 18, color: checkColor)
              : null,
        ),
      ),
    );
  }
}
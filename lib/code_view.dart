import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';

import 'widget_registry.dart';

/// Muestra la demo y un botón flotante "Code" encima.
class DemoFrame extends StatelessWidget {
  const DemoFrame({super.key, required this.entry});

  final WidgetEntry entry;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Stack(
      children: <Widget>[
        Positioned.fill(child: Builder(builder: entry.builder)),
        Positioned(
          right: 16,
          bottom: bottomInset + 16,
          child: CupertinoButton.filled(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            borderRadius: const BorderRadius.all(Radius.circular(20)),
            onPressed: () => _showCode(context),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(CupertinoIcons.chevron_left_slash_chevron_right, size: 18),
                SizedBox(width: 6),
                Text('Code'),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _showCode(BuildContext context) {
    Navigator.of(context).push(
      CupertinoSheetRoute<void>(
        scrollableBuilder: (context, controller) {
          return CodeSheet(entry: entry, scrollController: controller);
        },
      ),
    );
  }
}

class CodeSheet extends StatefulWidget {
  const CodeSheet({
    super.key,
    required this.entry,
    required this.scrollController,
  });

  final WidgetEntry entry;
  final ScrollController scrollController;

  @override
  State<CodeSheet> createState() => _CodeSheetState();
}

class _CodeSheetState extends State<CodeSheet> {
  String? _code;
  bool _failed = false;
  bool _copied = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final text = await rootBundle.loadString(widget.entry.sourcePath);
      if (!mounted) return;
      setState(() => _code = text);
    } catch (_) {
      if (!mounted) return;
      setState(() => _failed = true);
    }
  }

  Future<void> _copy() async {
    final code = _code;
    if (code == null) return;
    await Clipboard.setData(ClipboardData(text: code));
    if (!mounted) return;
    setState(() => _copied = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(widget.entry.sourcePath.split('/').last),
        leading: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: _code == null ? null : _copy,
          child: Icon(
            _copied ? CupertinoIcons.checkmark : CupertinoIcons.doc_on_doc,
          ),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Done'),
        ),
      ),
      child: SafeArea(child: _buildBody(context)),
    );
  }

  Widget _buildBody(BuildContext context) {
    if (_failed) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No se pudo cargar el código. Revisa que lib/widgets/ esté '
            'declarada en los assets del pubspec y reinicia la app.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }
    if (_code == null) {
      return const Center(child: CupertinoActivityIndicator());
    }

    return SingleChildScrollView(
      controller: widget.scrollController,
      padding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: CupertinoColors.secondarySystemBackground.resolveFrom(context),
          borderRadius: BorderRadius.circular(12),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Text(
            _code!,
            style: TextStyle(
              fontFamily: 'monospace',
              fontFamilyFallback: const <String>[
                'Menlo',
                'Consolas',
                'Courier New',
              ],
              fontSize: 12.5,
              height: 1.4,
              color: CupertinoColors.label.resolveFrom(context),
            ),
          ),
        ),
      ),
    );
  }
}
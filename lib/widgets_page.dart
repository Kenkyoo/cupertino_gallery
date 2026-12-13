import 'package:cupertino_ui/cupertino_ui.dart';
import 'catppuccin.dart';
import 'code_view.dart';
import 'widget_registry.dart';

class WidgetsPage extends StatefulWidget {
  const WidgetsPage({super.key});

  @override
  State<WidgetsPage> createState() => _WidgetsPageState();
}

class _WidgetsPageState extends State<WidgetsPage> {
  static const double _wideBreakpoint = 800;
  static const double _listWidth = 340;

  String _query = '';
  WidgetEntry? _selected;

  List<WidgetEntry> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widgetRegistry;
    return widgetRegistry
        .where((e) => e.title.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= _wideBreakpoint;
        final selected = _selected ?? widgetRegistry.first;
        final list = _buildList(context, isWide: isWide, selected: selected);

        if (!isWide) return list;

        return Row(
          children: <Widget>[
            SizedBox(width: _listWidth, child: list),
            Container(
              width: 1,
              color: CupertinoColors.separator.resolveFrom(context),
            ),
            Expanded(
              // La key reinicia el estado de la demo al cambiar de widget.
              child: DemoFrame(key: ValueKey(selected.title), entry: selected),
            ),
          ],
        );
      },
    );
  }

  Widget _buildList(
    BuildContext context, {
    required bool isWide,
    required WidgetEntry selected,
  }) {
    final entries = _filtered;

    return CupertinoPageScaffold(
      child: CustomScrollView(
        slivers: <Widget>[
          const CupertinoSliverNavigationBar(
            largeTitle: Text('Cupertino Gallery'),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: CupertinoSearchTextField(
                placeholder: 'Buscar widget',
                onChanged: (value) => setState(() => _query = value),
              ),
            ),
          ),
          if (entries.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: Text('Sin resultados')),
            )
          else
            for (final category in WidgetCategory.values)
              _buildSection(
                context,
                category,
                entries.where((e) => e.category == category).toList(),
                isWide: isWide,
                selected: selected,
              ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    WidgetCategory category,
    List<WidgetEntry> entries, {
    required bool isWide,
    required WidgetEntry selected,
  }) {
    if (entries.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    final palette = CatppuccinPalette.of(context);
    final accent = CupertinoTheme.of(context).primaryColor;

    return SliverToBoxAdapter(
      child: CupertinoListSection.insetGrouped(
        backgroundColor: palette.base,
        header: Text(category.label),
        children: <Widget>[
          for (final entry in entries)
            CupertinoListTile(
              backgroundColor: isWide && entry == selected
                  ? palette.highlight
                  : palette.card,
              leading: Icon(entry.icon, color: accent),
              title: Text(entry.title),
              trailing: const CupertinoListTileChevron(),
              onTap: () {
                if (isWide) {
                  setState(() => _selected = entry);
                } else {
                  Navigator.of(context).push(
                    CupertinoPageRoute<void>(
                      builder: (_) => DemoFrame(entry: entry),
                    ),
                  );
                }
              },
            ),
        ],
      ),
    );
  }
}
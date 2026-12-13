import 'package:cupertino_ui/cupertino_ui.dart';
import 'code_view.dart';
import 'widget_registry.dart';

class WidgetsPage extends StatefulWidget {
  const WidgetsPage({super.key});

  @override
  State<WidgetsPage> createState() => _WidgetsPageState();
}

class _WidgetsPageState extends State<WidgetsPage> {
  String _query = '';

  List<WidgetEntry> get _filtered {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return widgetRegistry;
    return widgetRegistry
        .where((e) => e.title.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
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
              ),
          const SliverPadding(padding: EdgeInsets.only(bottom: 24)),
        ],
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    WidgetCategory category,
    List<WidgetEntry> entries,
  ) {
    if (entries.isEmpty) {
      return const SliverToBoxAdapter(child: SizedBox.shrink());
    }
    return SliverToBoxAdapter(
      child: CupertinoListSection.insetGrouped(
        header: Text(category.label),
        children: <Widget>[
          for (final entry in entries)
            CupertinoListTile(
              leading: Icon(entry.icon),
              title: Text(entry.title),
              trailing: const CupertinoListTileChevron(),
              onTap: () {
                Navigator.of(context).push(
                  CupertinoPageRoute<void>(
                    builder: (_) => DemoFrame(entry: entry),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}
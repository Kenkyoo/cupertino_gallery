import 'package:cupertino_ui/cupertino_ui.dart';

import 'widgets/action_sheet_page.dart';
import 'widgets/activity_indicator_page.dart';
import 'widgets/alert_dialog_page.dart';
import 'widgets/button_page.dart';
import 'widgets/checkbox_page.dart';
import 'widgets/context_menu_page.dart';
import 'widgets/date_picker_page.dart';
import 'widgets/list_tile_page.dart';
import 'widgets/picker_page.dart';
import 'widgets/popup_surface_page.dart';
import 'widgets/radio_page.dart';
import 'widgets/scrollbar_page.dart';
import 'widgets/search_text_field_page.dart';
import 'widgets/segmented_control_page.dart';
import 'widgets/sheet_page.dart';
import 'widgets/slider_page.dart';
import 'widgets/sliding_segmented_control_page.dart';
import 'widgets/switch_page.dart';
import 'widgets/text_field_page.dart';
import 'widgets/text_theme_page.dart';
import 'widgets/time_picker_page.dart';

enum WidgetCategory {
  inputs('Controles'),
  pickers('Selectores'),
  overlays('Diálogos y menús'),
  feedback('Feedback'),
  layout('Listas y texto');

  const WidgetCategory(this.label);
  final String label;
}

class WidgetEntry {
  const WidgetEntry({
    required this.title,
    required this.icon,
    required this.category,
    required this.builder,
  });

  final String title;
  final IconData icon;
  final WidgetCategory category;
  final WidgetBuilder builder;

  String get sourcePath =>
    'lib/widgets/${title.toLowerCase().replaceAll(' ', '_')}_page.dart';
}

final List<WidgetEntry> widgetRegistry = <WidgetEntry>[
  WidgetEntry(
    title: 'Action Sheet',
    icon: CupertinoIcons.square_arrow_up,
    category: WidgetCategory.overlays,
    builder: (_) => const ActionSheetPage(),
  ),
  WidgetEntry(
    title: 'Activity Indicator',
    icon: CupertinoIcons.arrow_2_circlepath,
    category: WidgetCategory.feedback,
    builder: (_) => const ActivityIndicatorPage(),
  ),
  WidgetEntry(
    title: 'Alert Dialog',
    icon: CupertinoIcons.exclamationmark_triangle,
    category: WidgetCategory.overlays,
    builder: (_) => const AlertDialogPage(),
  ),
  WidgetEntry(
    title: 'Button',
    icon: CupertinoIcons.hand_point_right,
    category: WidgetCategory.inputs,
    builder: (_) => const ButtonPage(),
  ),
  WidgetEntry(
    title: 'Checkbox',
    icon: CupertinoIcons.checkmark_square,
    category: WidgetCategory.inputs,
    builder: (_) => const CheckboxPage(),
  ),
  WidgetEntry(
    title: 'Context Menu',
    icon: CupertinoIcons.ellipsis_circle,
    category: WidgetCategory.overlays,
    builder: (_) => const ContextMenuPage(),
  ),
  WidgetEntry(
    title: 'Date Picker',
    icon: CupertinoIcons.calendar,
    category: WidgetCategory.pickers,
    builder: (_) => const DatePickerPage(),
  ),
  WidgetEntry(
    title: 'List Tile',
    icon: CupertinoIcons.list_bullet,
    category: WidgetCategory.layout,
    builder: (_) => const ListTilePage(),
  ),
  WidgetEntry(
    title: 'Picker',
    icon: CupertinoIcons.chevron_up_chevron_down,
    category: WidgetCategory.pickers,
    builder: (_) => const PickerPage(),
  ),
  WidgetEntry(
    title: 'Popup Surface',
    icon: CupertinoIcons.rectangle_stack,
    category: WidgetCategory.overlays,
    builder: (_) => const PopupSurfacePage(),
  ),
  WidgetEntry(
    title: 'Radio',
    icon: CupertinoIcons.largecircle_fill_circle,
    category: WidgetCategory.inputs,
    builder: (_) => const RadioPage(),
  ),
  WidgetEntry(
    title: 'Scrollbar',
    icon: CupertinoIcons.arrow_up_down,
    category: WidgetCategory.layout,
    builder: (_) => const ScrollbarPage(),
  ),
  WidgetEntry(
    title: 'Search Text Field',
    icon: CupertinoIcons.search,
    category: WidgetCategory.inputs,
    builder: (_) => const SearchTextFieldPage(),
  ),
  WidgetEntry(
    title: 'Segmented Control',
    icon: CupertinoIcons.square_split_2x1,
    category: WidgetCategory.inputs,
    builder: (_) => const SegmentedControlPage(),
  ),
  WidgetEntry(
    title: 'Sheet',
    icon: CupertinoIcons.rectangle_on_rectangle,
    category: WidgetCategory.overlays,
    builder: (_) => const SheetPage(),
  ),
  WidgetEntry(
    title: 'Slider',
    icon: CupertinoIcons.slider_horizontal_3,
    category: WidgetCategory.inputs,
    builder: (_) => const SliderPage(),
  ),
  WidgetEntry(
    title: 'Sliding Segmented Control',
    icon: CupertinoIcons.square_split_2x1_fill,
    category: WidgetCategory.inputs,
    builder: (_) => const SlidingSegmentedControlPage(),
  ),
  WidgetEntry(
    title: 'Switch',
    icon: CupertinoIcons.power,
    category: WidgetCategory.inputs,
    builder: (_) => const SwitchPage(),
  ),
  WidgetEntry(
    title: 'Text Field',
    icon: CupertinoIcons.textbox,
    category: WidgetCategory.inputs,
    builder: (_) => const TextFieldPage(),
  ),
  WidgetEntry(
    title: 'Text Theme',
    icon: CupertinoIcons.textformat,
    category: WidgetCategory.layout,
    builder: (_) => const TextThemePage(),
  ),
  WidgetEntry(
    title: 'Time Picker',
    icon: CupertinoIcons.timer,
    category: WidgetCategory.pickers,
    builder: (_) => const TimePickerPage(),
  ),
];
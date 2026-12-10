import 'package:material_ui/material_ui.dart';

extension LabelBehaviorX on TextEditingController {
  FloatingLabelBehavior get labelBehavior => text.isNotEmpty ? .always : .auto;
}

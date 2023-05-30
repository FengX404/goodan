import 'package:flutter/material.dart';
import 'package:jian_qing_dan/models/list_item.dart';
import 'package:jian_qing_dan/themes.dart';

class ListItemWidget extends StatelessWidget {
  final ListItem item;
  final bool value;
  final Function(bool?) onChanged;

  const ListItemWidget({
    super.key,
    required this.item,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(
        item.text,
        style: TextStyle(
          color: item.checked ? Colors.grey : null,
          decoration: item.checked ? TextDecoration.lineThrough : null,
        ),
      ),
      value: value,
      onChanged: onChanged,
      activeColor: bambooGreen,
      controlAffinity: ListTileControlAffinity.leading,
    );
  }
}

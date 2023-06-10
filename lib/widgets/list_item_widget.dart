import 'package:flutter/material.dart';
import 'package:jian_qing_dan/models/list_item.dart';
import 'package:jian_qing_dan/themes.dart';

class ListItemWidget extends StatelessWidget {
  final ListItem item;
  final bool value;
  final Function(bool?) onChanged;
  final Future<bool?> Function(DismissDirection)? confirmDismiss;

  const ListItemWidget({
    super.key,
    required this.item,
    required this.value,
    required this.onChanged,
    required this.confirmDismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
        key: Key(item.id),
        background: Container(
          color: strawberryRed,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Icon(Icons.delete, color: Colors.white),
              ),
            ],
          ),
        ),
        secondaryBackground: Container(
          color: bambooGreen,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 20),
                child: Icon(Icons.edit, color: Colors.white),
              ),
            ],
          ),
        ),
        confirmDismiss: confirmDismiss,
        child: CheckboxListTile(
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
        )
    );
  }
}

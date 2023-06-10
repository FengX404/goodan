import 'package:uuid/uuid.dart';

class ListItem {
  String text;
  bool checked;
  int order;
  late String id;

  ListItem(this.text, this.checked, this.order) {
    // 为每个ListItem对象生成一个唯一的ID
    id = const Uuid().v4();
  }

  ListItem.fromJson(Map<String, dynamic> json)
      : text = json['text'],
        checked = json['checked'],
        order = json['order'],
        id = json['id'];

  Map<String, dynamic> toJson() => {
    'text': text,
    'checked': checked,
    'order': order,
    'id': id,
  };
}

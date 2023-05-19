class ListItem {
  String text;
  bool checked;
  int order;

  ListItem(this.text, this.checked, this.order);

  ListItem.fromJson(Map<String, dynamic> json)
      : text = json['text'],
        checked = json['checked'],
        order = json['order'];

  Map<String, dynamic> toJson() => {
    'text': text,
    'checked': checked,
    'order': order,
  };
}

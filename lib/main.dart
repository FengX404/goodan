import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
      home: MyApp(),
    ));

class ListItem {
  String text;
  bool checked;
  int order;

  ListItem(this.text, this.checked, this.order);
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;
  List<ListItem> _items = [];
  int _uncheckedCount = 0;

  // 白天主题
  final ThemeData _lightTheme = ThemeData(
    brightness: Brightness.light,
  );

  // 夜间主题
  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
  );

  @override
  void initState() {
    super.initState();
    reset();
  }

  void reset() {
    setState(() {
      _items = [
        ListItem('身份证', false, 1),
        ListItem('充电器', false, 2),
        ListItem('雨伞', false, 3),
        ListItem('拖鞋', false, 4),
        ListItem('洗发水', false, 5),
      ];
      _uncheckedCount = _items.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('简清单'),
        centerTitle: true,
        actions: [
          Builder(
            builder: (BuildContext context) {
              return Padding(
                padding: EdgeInsets.only(
                    right: MediaQuery.of(context).size.width * 0.01),
                child: IconButton(
                  icon: Icon(
                      _isDarkMode ? Icons.wb_sunny : Icons.nightlight_round),
                  onPressed: () {
                    setState(() {
                      _isDarkMode = !_isDarkMode;
                    });
                  },
                ),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '简清单',
                  style: TextStyle(
                    fontFamily: 'Pacific',
                    fontSize: 36.0,
                  ),
                ),
              ),
            ),
            ListTile(
              title: const Text('反馈和建议：_jianmiao'),
              onTap: () {
                // Handle item 1 press
              },
            )
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: _items.length,
        itemBuilder: (BuildContext context, int index) {
          ListItem item = _items[index];
          return CheckboxListTile(
            title: Text(
              item.text,
              style: TextStyle(
                color: item.checked ? Colors.grey : null,
                decoration: item.checked ? TextDecoration.lineThrough : null,
              ),
            ),
            value: item.checked,
            onChanged: (bool? value) {
              setState(() {
                if (value != null) {
                  item.checked = value;
                  if (value) {
                    // 选中复选框时，将元素移到列表末尾
                    _items.removeAt(index);
                    _items.add(item);
                    _uncheckedCount--;
                  } else {
                    _items.removeAt(index);
                    int newIndex = item.order-1 > _uncheckedCount ? _uncheckedCount : item.order -1;
                    _items.insert(newIndex, item);
                    _uncheckedCount++;
                  }
                  if(_uncheckedCount == _items.length) {
                    reset();
                  }
                }
              });
            },
          );
        },

      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final String? newItem = await showModalBottomSheet<String>(
              context: context,
              builder: (BuildContext context) {
                TextEditingController textEditingController =
                    TextEditingController();
                return Container(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      TextField(
                        controller: textEditingController,
                        keyboardType: TextInputType.text, // 设置键盘类型为文本
                        decoration: const InputDecoration(
                          hintText: '请输入清单项',
                        ),
                      ),
                      const SizedBox(height: 16.0),
                      ElevatedButton(
                        child: const Text('确认'),
                        onPressed: () {
                          Navigator.of(context)
                              .pop(textEditingController.text);
                        },
                      ),
                    ],
                  ),
                );
              });
          if (newItem != null && newItem.isNotEmpty) {
            setState(() {
              _items.add(ListItem(newItem, false, _items.length + 1));
            });
          }
        }
      ),
      backgroundColor: _isDarkMode
          ? _darkTheme.scaffoldBackgroundColor
          : _lightTheme.scaffoldBackgroundColor,
    );
  }
}

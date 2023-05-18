import 'package:flutter/material.dart';
import 'package:jian_qing_dan/models/list_item.dart';
import 'package:jian_qing_dan/widgets/list_item_widget.dart';
import 'package:jian_qing_dan/routes/pop_route.dart';
import 'package:jian_qing_dan/widgets/input_bottom_widget.dart';

void main() => runApp(const MaterialApp(
  home: MyApp(),
));

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // bool _isDarkMode = false;
  List<ListItem> _items = [];
  int _uncheckedCount = 0;
  bool _isFloatButtonVisible = true;

  // 白天主题
  final ThemeData _lightTheme = ThemeData(
      brightness: Brightness.light,
      primaryColor: Colors.blue
  );

  // 夜间主题
  final ThemeData _darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.indigo,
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
        title: const Text('简清单'),
        centerTitle: true,
        actions: [
          Builder(
            builder: (BuildContext context) {
              return Padding(
                padding: EdgeInsets.only(
                    right: MediaQuery.of(context).size.width * 0.01),
                child: IconButton(
                  icon: const Icon(Icons.restore),
                  onPressed: () {
                    reset();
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
          return ListItemWidget(
            item: item,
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
      floatingActionButton: Stack(
        children: [
          AnimatedOpacity(
            opacity: _isFloatButtonVisible ? 1.0: 0.0,
            duration: const Duration(milliseconds: 300),
            child: FloatingActionButton(
                child: const Icon(Icons.add),
                onPressed: () async {
                  setState(() {
                    _isFloatButtonVisible = false;
                  });
                  Navigator.push(context,
                      PopRoute(
                          child: InputBottomWidget(
                            onEditingCompleteText: (text){
                              setState(() {
                                _items.insert(_uncheckedCount, ListItem(text, false, _items.length+1));
                                _uncheckedCount++;
                                _isFloatButtonVisible = true;
                              });
                            },
                          )
                      )
                  );
                }
            ),
          )
        ],
      )
      // backgroundColor: _isDarkMode
      //     ? _darkTheme.scaffoldBackgroundColor
      //     : _lightTheme.scaffoldBackgroundColor,
    );
  }
}

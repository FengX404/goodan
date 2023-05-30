import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:jian_qing_dan/models/list_item.dart';
import 'package:jian_qing_dan/widgets/list_item_widget.dart';
import 'package:jian_qing_dan/routes/pop_route.dart';
import 'package:jian_qing_dan/widgets/input_bottom_widget.dart';
import "package:shared_preferences/shared_preferences.dart";
import 'themes.dart';

void main() => runApp(MaterialApp(
      theme: lightTheme,
      home: const MyApp(),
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

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsJson = prefs.getString('items');
    if (itemsJson != null) {
      final itemsMap = json.decode(itemsJson);
      setState(() {
        _items = List<ListItem>.from(
          itemsMap.map((item) => ListItem.fromJson(item)),
        );
        _uncheckedCount = _items
            .where((element) => !element.checked)
            .fold(0, (sum, element) => sum + 1);
      });
    } else {
      setState(() {
        _items = [
          ListItem('1', false, 1),
          ListItem('2', false, 2),
          ListItem('3', false, 3),
          ListItem('4', false, 4),
          ListItem('5', false, 5),
        ];
        _uncheckedCount = _items.length;
      });
    }
  }

  void _saveItems() async {
    final prefs = await SharedPreferences.getInstance();
    final itemsJson = json.encode(_items.map((item) => item.toJson()).toList());
    await prefs.setString('items', itemsJson);
  }

  void reset() {
    setState(() {
      for (var item in _items) {
        item.checked = false;
      }
      _items.sort((a, b) => a.order.compareTo(b.order));
      _uncheckedCount = _items.length;
      _saveItems();
    });
  }

  void sort() {}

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
                  color: bambooGreen,
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '简清单',
                    style: TextStyle(
                        fontFamily: 'Pacific',
                        fontSize: 36.0,
                        color: Colors.white),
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
        body: Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.01),
            child: ReorderableListView.builder(
              itemCount: _items.length,
              itemBuilder: (BuildContext context, int index) {
                ListItem item = _items[index];
                return ListItemWidget(
                  key: ValueKey(item), // 为每个列表项提供一个唯一的 key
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
                          var sublist = _items.sublist(_uncheckedCount);
                          sublist.sort((a, b) => a.order.compareTo(b.order));
                          _items.setRange(
                              _uncheckedCount, _items.length, sublist);
                        } else {
                          _items.removeAt(index);
                          int newIndex = item.order - 1 > _uncheckedCount
                              ? _uncheckedCount
                              : item.order - 1;
                          if (newIndex < 0) {
                            newIndex = 0;
                          }
                          _items.insert(newIndex, item);
                          _uncheckedCount++;
                          var sublist = _items.sublist(0, _uncheckedCount);
                          sublist.sort((a, b) => a.order.compareTo(b.order));
                          _items.setRange(0, _uncheckedCount, sublist);
                        }
                        if (_uncheckedCount == _items.length) {
                          reset();
                        }
                        _saveItems();
                      }
                    });
                  },
                );
              },
              onReorder: (int oldIndex, int newIndex) {
                setState(() {
                  if (newIndex > oldIndex) {
                    newIndex -= 1;
                  }
                  ListItem item = _items.removeAt(oldIndex);
                  _items.insert(newIndex, item);

                  // 更新元素的顺序
                  for (int i = 0; i < _items.length; i++) {
                    _items[i].order = i + 1;
                  }

                  _saveItems();
                });
              },
            )),
        floatingActionButton: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.fastOutSlowIn,
          transform: Matrix4.translationValues(
            0.0,
            _isFloatButtonVisible ? 0.0 : 80.0,
            0.0,
          ),
          child: FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: () async {
                setState(() {
                  _isFloatButtonVisible = false;
                });
                Navigator.push(context, PopRoute(
                  child: InputBottomWidget(
                    onEditingCompleteText: (text) {
                      setState(() {
                        _items.insert(_uncheckedCount,
                            ListItem(text, false, _items.length + 1));
                        _uncheckedCount++;
                        _isFloatButtonVisible = true;
                        _saveItems();
                      });
                    },
                  ),
                )).then((value) => {
                      setState(() {
                        _isFloatButtonVisible = true;
                      })
                    });
              }),
        )
        // backgroundColor: _isDarkMode
        //     ? _darkTheme.scaffoldBackgroundColor
        //     : _lightTheme.scaffoldBackgroundColor,
        );
  }
}

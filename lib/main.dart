import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
          ListItem('身份证', false, 1),
          ListItem('手机充电器', false, 2),
          ListItem('充电宝', false, 3),
          ListItem('相机(含充电器、电池、滤镜)', false, 4),
          ListItem('蓝牙耳机', false, 5),
          ListItem('剃须刀', false,  6),
          ListItem('肥皂', false, 7),
          ListItem('香皂', false, 8),
          ListItem('牙膏', false, 9),
          ListItem('牙刷', false, 10),
          ListItem('当季换洗衣物', false, 11),
          ListItem('睡衣', false, 12),
          ListItem('袜子', false, 13),
          ListItem('水杯', false, 14),
          ListItem('消毒湿巾', false, 15),
          ListItem('手帕纸', false, 16),
          ListItem('雨伞', false, 17),
          ListItem('过敏药', false, 18),
          ListItem('野餐垫', false, 19),
          ListItem('遮阳帽', false, 20),
          ListItem('凉鞋/拖鞋', false, 21),
          ListItem('衣架', false, 22),
          ListItem('防晒衣', false, 23),
          ListItem('牙线', false, 24),
          ListItem('零食', false, 25),
          ListItem('手电筒', false, 26),
          ListItem('自拍杆', false, 27),
          ListItem('稳定器', false, 28),
          ListItem('吹风机', false, 29),
          ListItem('保鲜袋', false, 30),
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
        // drawer: Drawer(
        //   child: ListView(
        //     padding: EdgeInsets.zero,
        //     children: <Widget>[
        //       const DrawerHeader(
        //         decoration: BoxDecoration(
        //           color: bambooGreen,
        //         ),
        //         child: Align(
        //           alignment: Alignment.centerLeft,
        //           child: Text(
        //             '简清单',
        //             style: TextStyle(
        //                 fontFamily: 'Pacific',
        //                 fontSize: 36.0,
        //                 color: Colors.white),
        //           ),
        //         ),
        //       ),
        //       ListTile(
        //         title: const Text('公众号：简喵科技'),
        //         onTap: () {
        //           // 将文本复制到剪贴板中
        //           Clipboard.setData(const ClipboardData(text: '简喵科技'));
        //
        //
        //         },
        //       )
        //     ],
        //   ),
        // ),
        body: Padding(
            padding:
                EdgeInsets.only(right: MediaQuery.of(context).size.width * 0),
            child: ReorderableListView.builder(
              itemCount: _items.length,
              itemBuilder: (BuildContext context, int index) {
                ListItem item = _items[index];
                return ListItemWidget(
                  key: ValueKey(item),
                  // 为每个列表项提供一个唯一的 key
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
                  confirmDismiss: (DismissDirection direction) async {
                    if (direction == DismissDirection.endToStart) {
                      // 用户从右向左滑动列表项，触发编辑操作
                      await showDialog<bool>(
                        context: context,
                        builder: (BuildContext context) {
                          // 创建一个TextEditingController对象并将其传递给文本输入框
                          final TextEditingController controller = TextEditingController(text: _items[index].text);
                          // 弹出编辑弹窗
                          return AlertDialog(
                            title: const Text('编辑'),
                            content: TextFormField(
                              controller: controller,
                            ),
                            actions: <Widget>[
                              TextButton(
                                child: const Text('取消'),
                                onPressed: () => Navigator.of(context).pop(false),
                              ),
                              TextButton(
                                child: const Text('保存'),
                                onPressed: () {
                                  // 保存编辑的内容
                                  setState(() {
                                    item.text = controller.text;
                                  });
                                  Navigator.of(context).pop(true);
                                },
                              ),
                            ],
                          );
                        },
                      );
                      return false;
                    } else if (direction == DismissDirection.startToEnd) {
                      // 删除操作
                      setState(() {
                        if(!item.checked) {
                          _uncheckedCount--;
                        }
                        _items.removeAt(index);
                      });
                      return true;
                    } else {
                      return false;
                    }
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

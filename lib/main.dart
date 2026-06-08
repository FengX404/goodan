import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:goodan/models/list_item.dart';
import 'package:goodan/widgets/list_item_widget.dart';
import 'package:goodan/routes/pop_route.dart';
import 'package:goodan/widgets/input_bottom_widget.dart';
import "package:shared_preferences/shared_preferences.dart";
import 'themes.dart';
import 'constants/default_items.dart';

void main() => runApp(MaterialApp(
      theme: lightTheme,
      home: const MyApp(),
    ));

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  List<ListItem> _items = [];
  int _uncheckedCount = 0;
  bool _isFloatButtonVisible = true;
  Timer? _saveTimer;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadItems();
  }

  void _loadItems() async {
    setState(() {
      _isLoading = true;
    });
    try {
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
          _isLoading = false;
        });
      } else {
        setState(() {
          _items = getDefaultItems();
          _uncheckedCount = _items.length;
          _isLoading = false;
        });
      }
    } catch (e) {
      // 如果加载失败,使用默认数据
      setState(() {
        _items = getErrorFallbackItems();
        _uncheckedCount = _items.length;
        _isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    _saveTimer?.cancel();
    super.dispose();
  }

  void _saveItems() {
    // 取消之前的保存操作
    _saveTimer?.cancel();
    // 延迟500ms后保存,避免频繁IO操作
    _saveTimer = Timer(const Duration(milliseconds: 500), () async {
      try {
        final prefs = await SharedPreferences.getInstance();
        final itemsJson = json.encode(_items.map((item) => item.toJson()).toList());
        await prefs.setString('items', itemsJson);
      } catch (e) {
        // 保存失败时,用户可以继续使用,但数据可能无法持久化
        // 在实际应用中,可以显示错误提示
      }
    });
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
        body: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : Padding(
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
                      // 删除操作 - 添加确认对话框
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text('确认删除'),
                            content: const Text('确定要删除这个清单项吗?'),
                            actions: <Widget>[
                              TextButton(
                                child: const Text('取消'),
                                onPressed: () => Navigator.of(context).pop(false),
                              ),
                              TextButton(
                                child: const Text('删除'),
                                onPressed: () => Navigator.of(context).pop(true),
                              ),
                            ],
                          );
                        },
                      );
                      if (confirm == true) {
                        setState(() {
                          if(!item.checked) {
                            _uncheckedCount--;
                          }
                          _items.removeAt(index);
                          _saveItems();
                        });
                        return true;
                      }
                      return false;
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
        );
  }
}

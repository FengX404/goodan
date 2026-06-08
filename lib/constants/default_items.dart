import 'package:goodan/models/list_item.dart';

/// 默认清单项列表
/// 用于首次启动应用时初始化数据
List<ListItem> getDefaultItems() {
  return [
    ListItem('身份证', false, 1),
    ListItem('手机充电器', false, 2),
    ListItem('充电宝', false, 3),
    ListItem('相机(含充电器、电池、滤镜)', false, 4),
    ListItem('蓝牙耳机', false, 5),
    ListItem('剃须刀', false, 6),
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
}

/// 错误情况下使用的简化默认清单
List<ListItem> getErrorFallbackItems() {
  return [
    ListItem('身份证', false, 1),
    ListItem('手机充电器', false, 2),
    ListItem('充电宝', false, 3),
  ];
}

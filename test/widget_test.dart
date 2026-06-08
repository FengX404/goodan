import 'package:flutter_test/flutter_test.dart';
import 'package:goodan/models/list_item.dart';
import 'package:goodan/constants/default_items.dart';

void main() {
  group('ListItem Model Tests', () {
    test('ListItem should be created with correct properties', () {
      final item = ListItem('Test Item', false, 1);
      
      expect(item.text, 'Test Item');
      expect(item.checked, false);
      expect(item.order, 1);
      expect(item.id, isNotNull);
      expect(item.id, isNotEmpty);
    });

    test('ListItem should be converted to JSON correctly', () {
      final item = ListItem('Test Item', true, 2);
      final json = item.toJson();
      
      expect(json['text'], 'Test Item');
      expect(json['checked'], true);
      expect(json['order'], 2);
      expect(json['id'], item.id);
    });

    test('ListItem should be created from JSON correctly', () {
      final json = {
        'text': 'JSON Item',
        'checked': true,
        'order': 3,
        'id': 'test-id-123',
      };
      
      final item = ListItem.fromJson(json);
      
      expect(item.text, 'JSON Item');
      expect(item.checked, true);
      expect(item.order, 3);
      expect(item.id, 'test-id-123');
    });

    test('ListItem JSON conversion should be reversible', () {
      final originalItem = ListItem('Reversible Item', false, 4);
      final json = originalItem.toJson();
      final restoredItem = ListItem.fromJson(json);
      
      expect(restoredItem.text, originalItem.text);
      expect(restoredItem.checked, originalItem.checked);
      expect(restoredItem.order, originalItem.order);
      expect(restoredItem.id, originalItem.id);
    });

    test('Each ListItem should have a unique ID', () {
      final item1 = ListItem('Item 1', false, 1);
      final item2 = ListItem('Item 2', false, 2);
      
      expect(item1.id, isNot(equals(item2.id)));
    });
  });

  group('Default Items Tests', () {
    test('getDefaultItems should return a list of 30 items', () {
      final items = getDefaultItems();
      
      expect(items.length, 30);
    });

    test('All default items should be unchecked', () {
      final items = getDefaultItems();
      
      for (final item in items) {
        expect(item.checked, false);
      }
    });

    test('Default items should have correct order sequence', () {
      final items = getDefaultItems();
      
      for (int i = 0; i < items.length; i++) {
        expect(items[i].order, i + 1);
      }
    });

    test('Default items should contain essential items', () {
      final items = getDefaultItems();
      final itemTexts = items.map((item) => item.text).toList();
      
      expect(itemTexts, contains('身份证'));
      expect(itemTexts, contains('手机充电器'));
      expect(itemTexts, contains('充电宝'));
    });

    test('getErrorFallbackItems should return a list of 3 items', () {
      final items = getErrorFallbackItems();
      
      expect(items.length, 3);
    });

    test('Error fallback items should be unchecked', () {
      final items = getErrorFallbackItems();
      
      for (final item in items) {
        expect(item.checked, false);
      }
    });

    test('Error fallback items should have correct order sequence', () {
      final items = getErrorFallbackItems();
      
      for (int i = 0; i < items.length; i++) {
        expect(items[i].order, i + 1);
      }
    });
  });
}

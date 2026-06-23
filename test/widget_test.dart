// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:contacts_database/models/contact.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('contact converts to and from map', () {
    final createdAt = DateTime(2026, 6, 16);
    final contact = Contact(
      id: 1,
      userId: 'user-1',
      name: 'Aziz',
      phone: '+998901234567',
      createdAt: createdAt,
    );

    final restored = Contact.fromMap(contact.toMap());

    expect(restored.id, 1);
    expect(restored.userId, 'user-1');
    expect(restored.name, 'Aziz');
    expect(restored.phone, '+998901234567');
    expect(restored.createdAt, createdAt);
  });
}

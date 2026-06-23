import 'package:contacts_database/models/contact.dart';
import 'package:hive_ce/hive.dart';

class ContactStorage {
  ContactStorage._();

  static final ContactStorage instance = ContactStorage._();

  String _boxName(String userId) => 'contacts_$userId';

  Future<Box<dynamic>> _openBox(String userId) {
    return Hive.openBox<dynamic>(_boxName(userId));
  }

  Future<List<Contact>> getContacts(String userId) async {
    final box = await _openBox(userId);
    final contacts = <Contact>[];

    for (final key in box.keys) {
      final value = box.get(key);
      if (key is! int || value is! Map) continue;

      contacts.add(
        Contact.fromMap(
          Map<String, Object?>.from(value),
        ).copyWith(id: key, userId: userId),
      );
    }

    contacts.sort(
      (first, second) =>
          first.name.toLowerCase().compareTo(second.name.toLowerCase()),
    );
    return contacts;
  }

  Future<Contact> insertContact(Contact contact, String userId) async {
    final box = await _openBox(userId);
    final contactWithUser = contact.copyWith(userId: userId);
    final data = contactWithUser.toMap()..remove('id');
    final id = await box.add(data);

    return contactWithUser.copyWith(id: id);
  }

  Future<void> updateContact(Contact contact, String userId) async {
    final id = contact.id;
    if (id == null) {
      throw ArgumentError('Contact id is required for update');
    }

    final box = await _openBox(userId);
    final data = contact.copyWith(userId: userId).toMap()..remove('id');
    await box.put(id, data);
  }

  Future<void> deleteContact(int id, String userId) async {
    final box = await _openBox(userId);
    await box.delete(id);
  }
}

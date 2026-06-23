import 'package:contacts_database/models/contact.dart';
import 'package:equatable/equatable.dart';

enum ContactStatus { initial, loading, success, failure }

class ContactState extends Equatable {
  const ContactState({
    this.status = ContactStatus.initial,
    this.contacts = const [],
    this.message = '',
  });

  final ContactStatus status;
  final List<Contact> contacts;
  final String message;

  ContactState copyWith({
    ContactStatus? status,
    List<Contact>? contacts,
    String? message,
  }) {
    return ContactState(
      status: status ?? this.status,
      contacts: contacts ?? this.contacts,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, contacts, message];
}

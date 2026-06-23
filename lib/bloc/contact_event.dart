import 'package:contacts_database/models/contact.dart';
import 'package:equatable/equatable.dart';

sealed class ContactEvent extends Equatable {
  const ContactEvent();

  @override
  List<Object?> get props => [];
}

class LoadContacts extends ContactEvent {
  const LoadContacts();
}

class AddContact extends ContactEvent {
  const AddContact(this.contact);

  final Contact contact;

  @override
  List<Object?> get props => [contact];
}

class UpdateContact extends ContactEvent {
  const UpdateContact(this.contact);

  final Contact contact;

  @override
  List<Object?> get props => [contact];
}

class DeleteContact extends ContactEvent {
  const DeleteContact(this.id);

  final int id;

  @override
  List<Object?> get props => [id];
}

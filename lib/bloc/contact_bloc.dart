import 'package:contacts_database/bloc/contact_event.dart';
import 'package:contacts_database/bloc/contact_state.dart';
import 'package:contacts_database/data/contact_storage.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  ContactBloc(this._storage, this._userId) : super(const ContactState()) {
    on<LoadContacts>(_onLoadContacts);
    on<AddContact>(_onAddContact);
    on<UpdateContact>(_onUpdateContact);
    on<DeleteContact>(_onDeleteContact);
  }

  final ContactStorage _storage;
  final String _userId;

  Future<void> _onLoadContacts(
    LoadContacts event,
    Emitter<ContactState> emit,
  ) async {
    await _loadContacts(emit);
  }

  Future<void> _onAddContact(
    AddContact event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await _storage.insertContact(event.contact, _userId);
      await _loadContacts(emit);
    } catch (error) {
      emit(state.copyWith(status: ContactStatus.failure, message: '$error'));
    }
  }

  Future<void> _onUpdateContact(
    UpdateContact event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await _storage.updateContact(event.contact, _userId);
      await _loadContacts(emit);
    } catch (error) {
      emit(state.copyWith(status: ContactStatus.failure, message: '$error'));
    }
  }

  Future<void> _onDeleteContact(
    DeleteContact event,
    Emitter<ContactState> emit,
  ) async {
    try {
      await _storage.deleteContact(event.id, _userId);
      await _loadContacts(emit);
    } catch (error) {
      emit(state.copyWith(status: ContactStatus.failure, message: '$error'));
    }
  }

  Future<void> _loadContacts(Emitter<ContactState> emit) async {
    try {
      emit(state.copyWith(status: ContactStatus.loading));
      final contacts = await _storage.getContacts(_userId);
      emit(
        state.copyWith(
          status: ContactStatus.success,
          contacts: contacts,
          message: '',
        ),
      );
    } catch (error) {
      emit(state.copyWith(status: ContactStatus.failure, message: '$error'));
    }
  }
}

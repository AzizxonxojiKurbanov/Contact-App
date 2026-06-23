import 'package:contacts_database/bloc/contact_bloc.dart';
import 'package:contacts_database/bloc/contact_event.dart';
import 'package:contacts_database/data/contact_storage.dart';
import 'package:contacts_database/home/home_screen.dart';
import 'package:contacts_database/auth/auth_screen.dart';
import 'package:contacts_database/utils/app_colors.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: MyCol.background,
            body: Center(
              child: CircularProgressIndicator(color: MyCol.primary),
            ),
          );
        }

        final user = snapshot.data;
        if (user != null) {
          return BlocProvider(
            create: (_) =>
                ContactBloc(ContactStorage.instance, user.uid)
                  ..add(const LoadContacts()),
            child: const HomeScreen(),
          );
        }

        return const AuthScreen();
      },
    );
  }
}

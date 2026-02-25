import 'package:flutter/material.dart';
import 'package:mynotes/constants/routes.dart';
import 'package:mynotes/services/auth/auth_service.dart';
import 'package:mynotes/views/login_view.dart';
import 'package:mynotes/views/notes_view.dart';
import 'package:mynotes/views/register_view.dart';
import 'package:mynotes/views/verify_email_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); //to fix that initialize doesnt need to be done anytime user presses button
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const HomePage(),
      routes: {
        loginRoute: (context) => const LoginView(),
        registerRoute: (context) => const RegisterView(),
        notesRoute: (context) => const NotesView(),
        verifyEmailRoute: (context) => const VerifyEmailView(),
      },
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      //you cannot register twice
      //tell flutter to not build collumn before not finished this initialize - wrap with futurebuilder:
      future: AuthService.firebase().initialize(),
      builder: (context, snapshot) {
        //state fo an obj - snapshot
        //snnapshot - state - started, processing, sucess, failed of future - to visualize loading
        switch (snapshot.connectionState) {
          //autocomplete!
          case ConnectionState.done:
            final user = AuthService.firebase().currentUser;
            //anonymous user - not logged in yet
            if (user != null) {
              if (user.isEmailVerified) {
                return const NotesView();
              } else {
                return const VerifyEmailView();
              }
            } else {
              return const LoginView();
            }
          default:
            return const CircularProgressIndicator(); // loading circle
        }
      },
      //onpressed is async tas
      //body has textbutton needs onpressed method & child - Text
    );
  }
}

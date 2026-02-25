import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/constants/routes.dart';
import 'package:mynotes/utilities/show_error_dialog.dart';

class LoginView extends StatefulWidget {
  //strg - stateful
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  late final TextEditingController _email;
  late final TextEditingController
  _password; //late - i promise  i assign value to it, before it is used

  @override
  void initState() {
    //type init - needs dispose too
    _email = TextEditingController();
    _password = TextEditingController(); //assign value on uese
    super.initState();
  }

  @override
  void dispose() {
    _email.dispose(); //needs dispose!
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Column(
        //wrap in colum
        children: [
          TextField(
            controller: _email,
            enableSuggestions: false,
            autocorrect: false,
            keyboardType: TextInputType.emailAddress, //keyboard has @
            decoration: const InputDecoration(
              hintText: 'Enter your email here', //decoration hint
            ),
          ),
          TextField(
            controller: _password,
            obscureText: true, //invisible passw
            enableSuggestions: false,
            autocorrect: false,
            decoration: const InputDecoration(
              hintText: 'Enter your password here',
            ),
          ),
          TextButton(
            onPressed: () async {
              final email = _email.text; //grab latest input-text from fields
              final password = _password.text;

              try {
                await FirebaseAuth.instance.signInWithEmailAndPassword(
                  //sign in create - login register!! not much change
                  email: email,
                  password: password,
                );
                final user = FirebaseAuth.instance.currentUser;
                if (user?.emailVerified ?? false) {
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(notesRoute, (route) => false);
                } else {
                  //if note verified: go to verifyroute, not directly to notes
                  Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(verifyEmailRoute, (route) => false);
                }
              } on FirebaseAuthException catch (e) {
                //means not found
                if (e.code == 'user-not-found' ||
                    e.code == 'invalid-credential' ||
                    e.code == 'wrong-password') {
                  await showErrorDialog(context, 'Wrong credentials');
                } else {
                  await showErrorDialog(context, 'Error: ${e.code}');
                }
              } catch (e) {
                //e is obj
                await showErrorDialog(context, e.toString());
              }
            },
            child: const Text('Login'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(registerRoute, (route) => false);
              //remove enverything before pushing new route, new widget will replace old, false- removing everything from route
              //error with false bc pushing route to screen that has no scaffold, column need scaffold
              //give reg view a scaffold
            },
            child: const Text('Not registered yet? Register here!'),
          ),
        ],
      ),
    );
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/constants/routes.dart';
import 'package:mynotes/utilities/show_error_dialog.dart';

class RegisterView extends StatefulWidget {
  //stf
  const RegisterView({super.key});

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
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
      appBar: AppBar(title: const Text('Register')),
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
                await FirebaseAuth.instance.createUserWithEmailAndPassword(
                  email: email,
                  password: password,
                ); //creates user!! - returns future
                //send email before so extra step is
                final user = FirebaseAuth.instance.currentUser;
                await user?.sendEmailVerification(); //await!!

                Navigator.of(context).pushNamed(
                  verifyEmailRoute,
                ); //no remove until, bc user can go back
              } on FirebaseAuthException catch (e) {
                if (e.code == 'weak-password') {
                  await showErrorDialog(context, 'Weak password');
                } else if (e.code == 'email-already-in-use') {
                  await showErrorDialog(context, 'Email is already in use');
                } else if (e.code == 'invalid-email') {
                  await showErrorDialog(context, 'Invalid Email entered');
                } else {
                  await showErrorDialog(context, 'Error ${e.code}');
                }
              } catch (e) {
                await showErrorDialog(context, e.toString());
              }
            },
            child: const Text('Register'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(loginRoute, (route) => false);
            },
            child: const Text('Already got an account? Sign in here'),
          ),
        ],
      ),
    );
  }
}

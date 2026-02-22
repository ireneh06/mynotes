import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/firebase_options.dart';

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
      appBar: AppBar(
        title: const Text('Login'), //Text is stateless, Appbar is stateful
      ),
      body: FutureBuilder(
        //you cannot register twice
        //tell flutter to not build collumn before not finished this initialize - wrap with futurebuilder:
        future: Firebase.initializeApp(
          //to fix 'no firebase app' error
          //to fix configuration not found got to firebase.com - project - authentication allow password & email
          options: DefaultFirebaseOptions.currentPlatform,
        ),
        builder: (context, snapshot) {
          //state fo an obj - snapshot
          //snnapshot - state - started, processing, sucess, failed of future - to visualize loading
          switch (snapshot.connectionState) {
            //autocomplete!
            case ConnectionState.done:
              return Column(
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
                      final email =
                          _email.text; //grab latest input-text from fields
                      final password = _password.text;

                      try {
                        final userCredential = await FirebaseAuth.instance
                            .signInWithEmailAndPassword(
                              //sign in create - login register!! not much change
                              email: email,
                              password: password,
                            );
                        print(userCredential);
                      } on FirebaseAuthException catch (e) {
                        //means not found
                        if (e.code == 'user-not-found') {
                          print('User not found');
                        } else if (e.code == 'wrong-password') {
                          print('Wrong password');
                          print(e.code);
                        }
                      }
                    },
                    child: const Text('Login'),
                  ),
                ],
              );
            default:
              return const Text('Loading...');
          }
        },
      ), //onpressed is async tas
      //body has textbutton needs onpressed method & child - Text
    );
  }
}

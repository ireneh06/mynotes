import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:mynotes/firebase_options.dart';
import 'package:mynotes/views/login_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized(); //to fix that initialize doesnt need to be done anytime user presses button
  runApp(
    MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 132, 91, 204),
        ),
      ),
      home: const HomePage(),
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'), //Text is stateless, Appbar is stateful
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
              final user = FirebaseAuth
                  .instance
                  .currentUser; //anonymous user - not logged in yet
              if (user?.emailVerified ?? false) {
                //just user?.emailVf - error bc compared optional boolean to boolean
                print('you are a verified user');
              } else {
                print('Verify your email first');
              }
              return const Text('Done');
            default:
              return const Text('Loading...');
          }
        },
      ), //onpressed is async tas
      //body has textbutton needs onpressed method & child - Text
    );
  }
}
//10:21!!!
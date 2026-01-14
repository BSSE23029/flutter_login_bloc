import 'dart:async';
import 'validators.dart';
import 'package:rxdart/rxdart.dart';

// an bypass for potential errors
// class Bloc extends Object with Validators {}

class Bloc with Validators {
  // final _emailController = StreamController<String>();
  // final _passwordController = StreamController<String>();

  // final _email = StreamController<String?>.broadcast();
  // final _password = StreamController<String?>.broadcast();

  final _email = BehaviorSubject<String?>(); // essentially a stream controller, so everything else is same
  final _password = BehaviorSubject<String?>();

  // Add data to stream
  Stream<String?> get email => _email.stream.transform(validateEmail);
  Stream<String?> get password => _password.stream.transform(validatePassword);

  Stream<bool> get submitValid => Rx.combineLatest2(email, password, (e, p) => true);

  submit() {
    final validEmail = _email.value;
    final validPassword = _password.value;
    print('Email is $validEmail');
    print('Password is $validPassword');
  }

  // Change data
  Function(String?) get changeEmail => _email.sink.add;
  Function(String?) get changePassword => _password.sink.add;

  //just for convention
  dispose() {
    _email.close();
    _password.close();
  }
}

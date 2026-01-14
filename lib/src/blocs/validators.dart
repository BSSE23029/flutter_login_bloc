import 'dart:async';

mixin Validators {

  final validateEmail = StreamTransformer<String?, String>.fromHandlers(
    handleData: (email, sink) {
      // First, check if email is null or not a String that contains '@'.
      // The `?.` is the "null-aware" operator.
      // `email?.contains('@')` evaluates to `true`, `false`, or `null`.
      // We explicitly check for `== true` to handle all cases correctly.
      if (email != null && email.contains('@')) {
        sink.add(email); // We can now safely use '!' because we know email is not null.
      } else {
        sink.addError('Enter a valid email');
      }
    }
  );

  final validatePassword = StreamTransformer<String?, String>.fromHandlers(
    handleData: (password, sink) {
      if (password != null && password.length >= 4) {
        sink.add(password);
      } else {
        sink.addError('Password must be at least 4 characters');
      }
    }
  );
}
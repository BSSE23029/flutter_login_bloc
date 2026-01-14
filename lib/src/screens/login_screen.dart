import 'package:flutter/material.dart';
import '../blocs/bloc.dart';
import '../blocs/provider.dart';

class LoginScreen extends StatelessWidget {

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final bloc = Provider.of(context);

    return Container(
      margin: EdgeInsets.all(20.0),
      child: Column(
        children: [
          emailField(bloc),
          passwordField(bloc),
          Container(margin: EdgeInsets.only(top: 25.0)),
          submitButton(bloc),
        ],
      ),
    );
  }

  Widget emailField(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.email,
      builder: (context, snapshot) {
        return TextField(
          // onChanged: (newValue) {
          //   bloc.changeEmail(newValue);
          // },
          onChanged: bloc.changeEmail,
          keyboardType: TextInputType.visiblePassword,
          decoration: InputDecoration(
            icon: Icon(Icons.email),
            labelText: 'Email Address',
            hintText: 'you@example.com',
            errorText: snapshot.error
                ?.toString(), // ? ensures avoid calling toString if null
          ),
        );
      },
    );
  }

  Widget passwordField(Bloc bloc) {
    return StreamBuilder(
      stream: bloc.password,
      builder: (context, snapshot) {
        return TextField(
          // onChanged: (newValue) {
          //   bloc.changePassword(newValue);
          // },
          onChanged: bloc.changePassword,
          obscureText: true,
          decoration: InputDecoration(
            icon: Icon(Icons.lock),
            labelText: 'Password',
            hintText: 'password',
            errorText: snapshot.error?.toString(),
          ),
        );
      },
    );
  }

  Widget submitButton(Bloc bloc) {

    return StreamBuilder(
      stream: bloc.submitValid,
      builder: (context, snapshot) {
        return ElevatedButton( 
          onPressed: snapshot.hasData // not hasError
          ? bloc.submit
          : null,
          child: Text('Login')
        );
      },
    );
  }
}

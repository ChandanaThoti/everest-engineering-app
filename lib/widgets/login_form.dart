import 'package:everest_engineering/bloc/auth_bloc.dart';
import 'package:everest_engineering/bloc/auth_event.dart';
import 'package:everest_engineering/bloc/auth_state.dart';
import 'package:everest_engineering/cubit/auth_cubit.dart';
import 'package:everest_engineering/widgets/show_dialogue.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginState extends StatefulWidget {
  const LoginState({super.key});
  @override
  State<LoginState> createState() => _LoginForm();
}

class _LoginForm extends State<LoginState> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final isLogged = true;
  final emailRegex = RegExp(
    r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+",
  );
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Form(
          child: Padding(
            padding: EdgeInsets.only(top: 50, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextFormField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    hintText: "Chandana",
                    labelText: "User Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Person name is required';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    hintText: "chandu@example.com",
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Email is required';
                    }
                    if (!emailRegex.hasMatch(value)) {
                      return "Enter Valid email";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () => {
                    context.read<AuthBloc>().add(
                      AuthLogin(
                        username: _usernameController.text,
                        email: _emailController.text,
                        isLogged: isLogged,
                      ),
                    ),
                    Dialogue.showDialogue(context, _usernameController.text),
                  },

                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.all<Color>(
                      const Color.fromARGB(255, 33, 32, 32),
                    ),
                    foregroundColor: WidgetStateProperty.all<Color>(
                      const Color.fromARGB(255, 245, 243, 243),
                    ),
                  ),
                  child: Text("Login"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

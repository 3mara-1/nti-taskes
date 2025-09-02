import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn6/featuer/home/view/screens/home_Screen.dart';
import 'package:learn6/featuer/home/view/screens/signup_screen.dart';
import 'package:learn6/featuer/home/view/widget/custom_text_form.dart';
import 'package:learn6/featuer/home/view/widget/validator.dart';
import 'package:learn6/featuer/states/cubit/login_cubit.dart';

class Login extends StatelessWidget {
  Login({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('login'),
        centerTitle: true,
        backgroundColor: Colors.blue
      ),
      body: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Center(
          child: Form(
            key: formkey,
            child: SizedBox(
              height: 300,
              width: 300,
              child: Card(
                color: Colors.grey.shade200,
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomTextForm(
                        controller: email,
                        hintText: 'Enter email',
                        labelText: 'Email',
                        prefixIcon: Icons.email,
                        validator: (val) {
                          return MyValidators.emailValidator(val);
                        },
                      ),

                      CustomTextForm(
                        controller: password,
                        hintText: 'Enter password',
                        labelText: 'Password',
                        prefixIcon: Icons.lock,
                        suffixIcon: Icons.visibility,
                        validator: (val) {
                          return MyValidators.passwordValidator(val);
                        },
                      ),
                      BlocConsumer<LoginCubit, LoginState>(
                        listener: (context, state) {
                          if (state is LoginSuccess) {
                            if (state.data['status'] == "success") {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.green,

                                  content: Center(
                                    child: Text(state.data['message']),
                                  ),
                                ),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => Home()),
                              );
                            }
                            if (state.data['status'] == "error") {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Center(
                                    child: Text(state.data['message']),
                                  ),
                                ),
                              );
                            }
                          }
                        },

                        builder: (context, state) {
                          return IconButton(
                            onPressed: () {
                              LoginCubit.get(context).lodin(
                                email: email.text,
                                password: password.text,
                              );
                            },
                            icon: Icon(Icons.login_rounded),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

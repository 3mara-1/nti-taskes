import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:learn6/featuer/home/view/screens/home_Screen.dart';
import 'package:learn6/featuer/home/view/screens/login_screen.dart';
import 'package:learn6/featuer/home/view/widget/custom_text_form.dart';
import 'package:learn6/featuer/home/view/widget/gender_selction.dart';
import 'package:learn6/featuer/home/view/widget/validator.dart';
import 'package:learn6/featuer/states/cubit/login_cubit.dart';

class SignUp extends StatelessWidget {
  SignUp({super.key});
  TextEditingController email = TextEditingController();
  TextEditingController name = TextEditingController();
  TextEditingController gender = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController id = TextEditingController();
  GlobalKey<FormState> formkey = GlobalKey();
  ImagePicker picker = ImagePicker();
  File? imagefile;
  addImage() async {
    var image = await picker.pickImage(source: ImageSource.camera);
    imagefile = File(image!.path);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        centerTitle: true,
        backgroundColor: Colors.blue
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          child: Center(
            child: Form(
              key: formkey,
              child: SizedBox(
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
                        CircleAvatar(
                          backgroundImage: imagefile != null
                              ? FileImage(imagefile!)
                              : null,
                          radius: 40,
                          backgroundColor: Colors.white,
                          child: IconButton(
                            onPressed: () => addImage(),
                            icon: Icon(Icons.camera_alt),
                          ),
                        ),
                        SizedBox(height: 10),
                        CustomTextForm(
                          controller: name,
                          hintText: 'name',
                          labelText: 'enter your name',
                          prefixIcon: Icons.person,
                          keyboardType: TextInputType.name,
                          validator: (val) {
                            return MyValidators.displayNamevalidator(val);
                          },
                        ),
                        SizedBox(height: 20),
                        CustomTextForm(
                          controller: email,
                          hintText: 'Enter email',
                          labelText: 'Email',
                          prefixIcon: Icons.email,
                          keyboardType: TextInputType.emailAddress,
                          validator: (val) {
                            return MyValidators.emailValidator(val);
                          },
                        ),
                        SizedBox(height: 20),
                        GenderSelection(genderController: gender),

                        // CustomTextForm(
                        //   controller: gender,
                        //   hintText: 'gender',
                        //   labelText: 'enter your gender',
                        //   prefixIcon: Icons.male_rounded,
                        //   keyboardType: TextInputType.name,
                        //   validator: (val) {
                        //     return MyValidators.genderValidator(value: val);
                        //   }
                        // ),
                        SizedBox(height: 20),
                        CustomTextForm(
                          controller: phone,
                          hintText: 'phone',
                          labelText: 'enter your phone',
                          prefixIcon: Icons.phone,
                          keyboardType: TextInputType.number,

                          validator: (val) {
                            return MyValidators.phoneValidator(val);
                          },
                        ),
                        SizedBox(height: 20),

                        CustomTextForm(
                          controller: id,
                          hintText: 'Enter id',
                          labelText: 'Id',
                          prefixIcon: Icons.lock,
                          // suffixIcon: Icons.visibility,
                          validator: (val) {
                            return MyValidators.nationalIdValidator(val);
                          },
                        ),
                        SizedBox(height: 20),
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
                        SizedBox(height: 20),
                        Divider(thickness: 2),
                        SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account',
                              style: TextStyle(fontSize: 15),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BlocProvider(
                                      create: (context) => LoginCubit(),
                                      child: Login(),
                                    ),
                                  ),
                                );
                              },
                              child: Text("Login"),
                            ),
                          ],
                        ),

                        BlocConsumer<LoginCubit, LoginState>(
                          listener: (context, state) {
                            if (state is Register) {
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
                                  MaterialPageRoute(
                                    builder: (context) => Home(),
                                  ),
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
                                LoginCubit.get(context).register(
                                  name: name.text.trim(),
                                  phone: phone.text.trim(),
                                  gender: gender.text.trim(),
                                  nationalId: id.text.trim(),
                                  // profileImage: "",
                                  email: email.text.trim(),
                                  password: password.text.trim(),
                                );
                              },
                              icon: Icon(Icons.login),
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
      ),
    );
  }
}

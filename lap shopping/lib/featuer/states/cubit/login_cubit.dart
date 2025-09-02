import 'package:bloc/bloc.dart';
import 'package:learn6/featuer/home/repository/auth/data/auth.dart';
import 'package:meta/meta.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());
  static LoginCubit get(context) => BlocProvider.of(context);
  Auth api = Auth();
  lodin({required String email, required String password}) async {
    emit(Logined());
    var data = await api.lodinData(email: email, password: password);
    emit(LoginSuccess(data));
  }

  register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String nationalId,
    required String gender,
     String? profileImage,
  })async {
    emit(Logined());
   var data=await api.registerData(
      email: email,
      password: password,
      name: name,
      phone: phone,
      nationalId: nationalId,
      gender: gender,
      // profileImage: profileImage,
    );
    emit(Register(data));
  }
}

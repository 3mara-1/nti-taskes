import 'package:learn5/featuer/model/lap_model%20.dart';





sealed class LapState {

}
class lapInit extends LapState{

}
class lapSuccess extends LapState{
  final List<LaModel> laptops;
  lapSuccess({required this.laptops});

}
























// @immutable
// sealed class LapState {

// }

// final class LapInitial extends LapState {}

// final class LapLoading extends LapState {}

// final class LapSuccess extends LapState {
//   final List<LaModel> laptops;

//    LapSuccess({required this.laptops});
// }

// final class LapError extends LapState {
//   final String message;

//    LapError({required this.message});
// }
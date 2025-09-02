import 'package:bloc/bloc.dart';
import 'package:learn5/featuer/home/cubit/lap_state.dart';
import 'package:learn5/featuer/model/lap_data.dart';
import 'package:learn5/featuer/model/lap_model%20.dart';

class LapCubit extends Cubit<LapState> {
  LapCubit() : super(lapInit());
  List<LaModel> laptops = [];
  final LapData _lapData = LapData();
  void getLaptops() async {
laptops = await _lapData.getData();
    emit(lapSuccess(laptops: laptops));
  }
}






















// part 'lap_state.dart';

// class LapCubit extends Cubit<LapState> {
//   LapCubit() : super(LapInitial());

//   final LapData _lapData = LapData();
//   List<LaModel> laptops = [];

//   void getLaptops() async {
//     try {
//       emit(LapLoading());
//       laptops = await _lapData.getData();
//       emit(LapSuccess(laptops: laptops));
//     } catch (e) {
//       emit(LapError(message: e.toString()));
//     }
//   }

// void searchLaptops(String query) {
//     if (query.isEmpty) {
//       emit(LapSuccess(laptops: laptops));
//     } else {
//       final filteredLaptops = laptops
//           .where((laptop) => 
//               laptop.name.toLowerCase().contains(query.toLowerCase()) ||
//               laptop.description.toLowerCase().contains(query.toLowerCase()))
//           .toList();
//       emit(LapSuccess(laptops: filteredLaptops));
//     }
//   }
// }
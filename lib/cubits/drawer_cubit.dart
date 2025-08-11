import 'package:bloc/bloc.dart';

class DrawerCubit extends Cubit<String> {
  DrawerCubit() : super('home');
  void selectItem(String item) => emit(item);
}

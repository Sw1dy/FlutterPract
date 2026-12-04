import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import '../../../models/dbms_item.dart';
import '../../../data/dbms_data.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    // 1. Переключаем состояние на "загрузка"
    emit(const HomeLoading());

    try {
      // 2. Имитация асинхронной операции (например, запрос к API)
      await Future.delayed(const Duration(milliseconds: 1500));

      // 3. Успех — отдаём список данных
      emit(HomeLoaded(dbmsItems));
    } catch (e) {
      // 4. Ошибка — передаём сообщение
      emit(HomeError('Не удалось загрузить данные'));
    }
  }
}
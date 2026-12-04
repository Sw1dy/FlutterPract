import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

import '../../../data/dbms_repository.dart';
import '../../../models/dbms_item.dart';

part 'home_event.dart';
part 'home_state.dart';


@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DbmsRepository repository;

  HomeBloc(this.repository) : super(const HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(const HomeLoading());

    try {
      // Реальный запрос к локальной БД через репозиторий
      final items = await repository.getAllItems();
      emit(HomeLoaded(items));
    } catch (e) {
      debugPrint('Ошибка загрузки элементов справочника: $e');
      emit(const HomeError('Не удалось загрузить данные'));
    }
  }
}
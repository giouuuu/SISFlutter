import 'package:flutter_kit/core/bloc/UI/ui_state_cubit.dart';
import 'package:get_it/get_it.dart';

final GetIt serviceLocator = GetIt.instance;

Future<void> initDependency() async {
  _initUI();
}

void _initUI() {
  serviceLocator.registerLazySingleton<UiStateCubit>(() => UiStateCubit());
}

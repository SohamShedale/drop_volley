import 'package:drop_volley/features/matches/presentation/bloc/date_selection_bloc.dart';
import 'package:get_it/get_it.dart';

void registerMatchesDependencies(GetIt getIt) {
  getIt.registerFactory<DateSelectionBloc>(() => DateSelectionBloc());
}

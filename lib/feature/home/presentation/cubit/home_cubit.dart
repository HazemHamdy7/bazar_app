import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_home_data_use_case.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeDataUseCase getHomeDataUseCase;

  HomeCubit({required this.getHomeDataUseCase}) : super(HomeInitial());

  Future<void> fetchHomeData() async {
    emit(HomeLoading());
    final result = await getHomeDataUseCase.call();
    result.fold(
      (failure) => emit(HomeError(failure.message)),
      (homeData) => emit(
        HomeLoaded(
          categories: homeData.categories,
          products: homeData.products,
        ),
      ),
    );
  }
}

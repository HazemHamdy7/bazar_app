import 'package:bazar_app/feature/profile/domain/usecases/profile_usecases.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final GetUserByIdUseCase getUserByIdUseCase;
  final GetUsersUseCase getUsersUseCase;

  ProfileCubit({
    required this.getUserByIdUseCase,
    required this.getUsersUseCase,
  }) : super(ProfileInitial());

  Future<void> fetchProfile({int userId = 1}) async {
    emit(ProfileLoading());
    final result = await getUserByIdUseCase.call(userId);
    result.fold(
      (failure) => emit(ProfileError(message: failure.message)),
      (user) => emit(ProfileLoaded(user: user)),
    );
  }
}

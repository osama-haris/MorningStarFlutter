import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/profile_setup/profile_setup_event.dart';
import 'package:morningstar/bloc/profile_setup/profile_setup_state.dart';
import '../../network_config/repositories/auth_repository.dart';

class ProfileSetupBloc extends Bloc<ProfileSetupEvent, ProfileSetupState> {
  final AuthRepository repository;

  ProfileSetupBloc(this.repository) : super(ProfileSetupInitial()) {
    on<ProfileSetupRequested>(_onProfileSetupRequested);
  }

  Future<void> _onProfileSetupRequested(
      ProfileSetupRequested event,
      Emitter<ProfileSetupState> emit,
      ) async {
    emit(ProfileSetupLoading());

    try {
      final response = await repository.updateProfile(event.request);

      emit(ProfileSetupSuccess(response.message));
    } catch (e) {
      emit(ProfileSetupFailure(e.toString()));
    }
  }
}


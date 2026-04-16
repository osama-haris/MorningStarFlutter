import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:morningstar/bloc/edit_profile/edit_profileEvent.dart';
import '../../network_config/repositories/auth_repository.dart';
import 'edit_ptofileState.dart';

class EditProfileBloc extends Bloc<EditProfileEvent, EditProfileState> {
  final AuthRepository repository;

  EditProfileBloc(this.repository) : super(EditProfileInitial()) {
    on<EditProfileEventRequested>(_onEditProfileRequested);
  }

  Future<void> _onEditProfileRequested(
    EditProfileEventRequested event,
    Emitter<EditProfileState> emit,
  ) async {
    emit(EditProfileLoading());

    try {
      final response = await repository.updateProfile(event.request);

      emit(EditProfileSuccess(response.message));
    } catch (e) {
      emit(EditProfileFailure(e.toString()));
    }
  }
}

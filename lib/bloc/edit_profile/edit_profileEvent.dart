import 'package:equatable/equatable.dart';

import '../../models/requests/update_profile_request.dart';

abstract class EditProfileEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class EditProfileEventRequested extends EditProfileEvent {
  final UpdateProfileRequest request;

  EditProfileEventRequested(this.request);
}

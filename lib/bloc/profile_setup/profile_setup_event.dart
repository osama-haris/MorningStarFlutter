import 'package:equatable/equatable.dart';

import '../../models/requests/update_profile_request.dart';

abstract class ProfileSetupEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ProfileSetupRequested extends ProfileSetupEvent {
  final UpdateProfileRequest request;

  ProfileSetupRequested(this.request);
}


import 'package:equatable/equatable.dart';

abstract class LogoutEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LogoutRequested extends LogoutEvent {
  final String fcm_token;


  LogoutRequested({
    required this.fcm_token,
  });

  Map<String, dynamic> toJson() {
    return {"fcm_token": fcm_token};
  }
}

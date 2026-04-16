import 'package:equatable/equatable.dart';

abstract class ChangePasswordEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class ChangePasswordEventRequested extends ChangePasswordEvent {
  final String old_password;
  final String new_password;

  ChangePasswordEventRequested({
    required this.old_password,
    required this.new_password,
  });

  Map<String, dynamic> toJson() {
    return {"old_password": old_password, "new_password": new_password};
  }
}

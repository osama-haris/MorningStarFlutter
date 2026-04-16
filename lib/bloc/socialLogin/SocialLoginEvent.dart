import 'package:equatable/equatable.dart';

abstract class SocialLoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SocialLoginRequested extends SocialLoginEvent {
  final String access_key;
  final String deviceToken;
  final String accountType;

  SocialLoginRequested({
    required this.access_key,
    required this.deviceToken,
    required this.accountType,
  });
}

// Extension for toDynamic()
extension SocialLoginRequestedExtension on SocialLoginRequested {
  Map<String, dynamic> toDynamic() {
    return {
      "access_key": access_key,
      "fcm_token": deviceToken,
      "account_type": accountType,
    };
  }
}
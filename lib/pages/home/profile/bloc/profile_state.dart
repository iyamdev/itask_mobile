part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState.initial() = _Initial;
  const factory ProfileState.successGetProfile(User user) = SuccessGetProfile;
  const factory ProfileState.successLogout() = SuccessLogout;
}

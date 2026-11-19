part of 'app_setting_bloc.dart';

enum AppSettingStatus { initial, loading, success, failure }

class AppSettingState extends Equatable {
  final AppSettingStatus status;
  final AppSettingModel appSetting;

  const AppSettingState({
    this.status = AppSettingStatus.initial,
    this.appSetting = const AppSettingModel(),
  });

  AppSettingState copyWith({
    AppSettingStatus? status,
    AppSettingModel? appSetting,
  }) {
    return AppSettingState(
      status: status ?? this.status,
      appSetting: appSetting ?? this.appSetting,
    );
  }

  @override
  List<Object?> get props => [status, appSetting];
}

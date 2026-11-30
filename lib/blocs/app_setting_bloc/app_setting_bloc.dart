import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_manager/models/app_setting_model.dart';
import 'package:money_manager/models/enums/account_book_color.dart';
import 'package:money_manager/models/enums/app_theme_mode.dart';
import 'package:money_manager/models/enums/first_day_of_week.dart';
import 'package:money_manager/repositories/app_setting_repository.dart';
import 'package:money_manager/core/errors/app_exception.dart';

part 'app_setting_event.dart';
part 'app_setting_state.dart';

class AppSettingBloc extends Bloc<AppSettingEvent, AppSettingState> {
  final AppSettingRepository appSettingRepository;

  AppSettingBloc({required this.appSettingRepository})
    : super(const AppSettingState()) {
    on<AppSettingInitialized>(_onAppSettingInitialized);
    on<AppSettingLanguageChanged>(_onAppSettingLanguageChanged);
    on<AppSettingThemeModeChanged>(_onAppSettingThemeModeChanged);
    on<AppSettingFirstDayOfWeekChanged>(_onAppSettingFirstDayOfWeekChanged);
    on<AppSettingColorPairChanged>(_onAppSettingColorPairChanged);
  }

  Future<void> _onAppSettingInitialized(
    AppSettingInitialized event,
    Emitter<AppSettingState> emit,
  ) async {
    if (state.status == AppSettingStatus.initial) {
      emit(state.copyWith(status: AppSettingStatus.loading));
    }
    try {
      final appSetting = await appSettingRepository.getAppSetting();
      emit(
        state.copyWith(
          status: AppSettingStatus.success,
          appSetting: appSetting,
        ),
      );
    } on AppException {
      emit(state.copyWith(status: AppSettingStatus.failure));
    }
  }

  Future<void> _onAppSettingLanguageChanged(
    AppSettingLanguageChanged event,
    Emitter<AppSettingState> emit,
  ) {
    return _appSettingUpdate(
      appSettingRepository.updateLanguage(
        event.languageCode,
        event.countryCode,
      ),
      emit,
    );
  }

  Future<void> _onAppSettingThemeModeChanged(
    AppSettingThemeModeChanged event,
    Emitter<AppSettingState> emit,
  ) {
    return _appSettingUpdate(
      appSettingRepository.updateThemeMode(event.appThemeMode),
      emit,
    );
  }

  Future<void> _onAppSettingFirstDayOfWeekChanged(
    AppSettingFirstDayOfWeekChanged event,
    Emitter<AppSettingState> emit,
  ) {
    return _appSettingUpdate(
      appSettingRepository.updateFirstDayOfWeek(event.firstDayOfWeek),
      emit,
    );
  }

  Future<void> _onAppSettingColorPairChanged(
    AppSettingColorPairChanged event,
    Emitter<AppSettingState> emit,
  ) {
    return _appSettingUpdate(
      appSettingRepository.updateColorPair(event.colorPair),
      emit,
    );
  }

  Future<void> _appSettingUpdate(
    Future<AppSettingModel> updatedSetting,
    Emitter<AppSettingState> emit,
  ) async {
    try {
      emit(
        state.copyWith(
          status: AppSettingStatus.success,
          appSetting: await updatedSetting,
        ),
      );
    } on AppException {
      emit(state.copyWith(status: AppSettingStatus.failure));
    }
  }
}

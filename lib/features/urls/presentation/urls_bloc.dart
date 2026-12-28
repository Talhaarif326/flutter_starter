import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_shortener_client/core/network/api_result.dart';
import 'package:url_shortener_client/features/urls/domain/url_entity.dart';
import 'package:url_shortener_client/features/urls/domain/url_repository.dart';

class UrlsState {
  const UrlsState({
    this.urls = const [],
    this.isLoading = false,
    this.isCreating = false,
    this.errorMessage,
    this.successMessage,
  });

  final List<ShortUrlEntity> urls;
  final bool isLoading;
  final bool isCreating;
  final String? errorMessage;
  final String? successMessage;

  UrlsState copyWith({
    List<ShortUrlEntity>? urls,
    bool? isLoading,
    bool? isCreating,
    String? errorMessage,
    String? successMessage,
    bool clearMessages = false,
  }) {
    return UrlsState(
      urls: urls ?? this.urls,
      isLoading: isLoading ?? this.isLoading,
      isCreating: isCreating ?? this.isCreating,
      errorMessage: clearMessages ? null : errorMessage ?? this.errorMessage,
      successMessage: clearMessages
          ? null
          : successMessage ?? this.successMessage,
    );
  }
}

sealed class UrlsEvent {
  const UrlsEvent();
}

class UrlsLoadRequested extends UrlsEvent {
  const UrlsLoadRequested();
}

class UrlShortenRequested extends UrlsEvent {
  const UrlShortenRequested(this.originalUrl);

  final String originalUrl;
}

class UrlsBloc extends Bloc<UrlsEvent, UrlsState> {
  UrlsBloc({required this.repository}) : super(const UrlsState()) {
    on<UrlsLoadRequested>(_onLoadRequested);
    on<UrlShortenRequested>(_onShortenRequested);
  }

  final UrlRepository repository;

  Future<void> _onLoadRequested(
    UrlsLoadRequested event,
    Emitter<UrlsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, clearMessages: true));
    final result = await repository.getUrls();
    result.when(
      success: (urls) => emit(state.copyWith(isLoading: false, urls: urls)),
      failure: (error) =>
          emit(state.copyWith(isLoading: false, errorMessage: error.message)),
    );
  }

  Future<void> _onShortenRequested(
    UrlShortenRequested event,
    Emitter<UrlsState> emit,
  ) async {
    emit(state.copyWith(isCreating: true, clearMessages: true));
    final result = await repository.shorten(event.originalUrl);
    result.when(
      success: (url) {
        final urls = [
          url,
          ...state.urls.where((item) => item.shortCode != url.shortCode),
        ];
        emit(
          state.copyWith(
            isCreating: false,
            urls: urls,
            successMessage: 'Your short link is ready.',
          ),
        );
      },
      failure: (error) =>
          emit(state.copyWith(isCreating: false, errorMessage: error.message)),
    );
  }
}

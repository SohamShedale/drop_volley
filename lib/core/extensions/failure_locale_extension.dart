import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';

extension FailureLocaleExtension on Failure {
  String localized(AppLocalizations locale) {
    final customMessage = message?.trim();
    if (customMessage != null && customMessage.isNotEmpty) {
      return customMessage;
    }

    return switch (this) {
      NetworkFailure() => locale.networkError,
      ServerFailure() => locale.serverError,
      RateLimitFailure() => locale.rateLimitError,
      BadRequestFailure() => locale.badRequestError,
      NotFoundFailure() => locale.notFoundError,
      UnexpectedFailure() => locale.unexpectedError,
      AuthenticationFailure() => locale.authenticationError,
      UserCancelledFailure() => locale.userCancelledError,
      SessionExpiredFailure() => locale.sessionExpiredError,
      InvalidCredentialFailure() => locale.invalidCredentialError,
      AccountExistsFailure() => locale.accountExistsError,
      AccountLinkRequiredFailure() => locale.accountLinkRequiredError,
    };
  }
}

import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/extensions/failure_locale_extension.dart';
import 'package:drop_volley/generated/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final locale = AppLocalizationsEn();

  group('FailureLocaleExtension', () {
    test('returns custom message when message is present and non-empty', () {
      const customMessage = 'The supplied auth credential is incorrect, malformed or has expired.';
      const failure = InvalidCredentialFailure(message: customMessage);

      expect(failure.localized(locale), customMessage);
    });

    test('falls back to localized string when message is null', () {
      const failure = InvalidCredentialFailure();

      expect(failure.localized(locale), locale.invalidCredentialError);
    });

    test('falls back to localized string when message is empty or whitespace', () {
      const failure = InvalidCredentialFailure(message: '   ');

      expect(failure.localized(locale), locale.invalidCredentialError);
    });

    test('falls back to serverError for ServerFailure when message is null', () {
      const failure = ServerFailure();

      expect(failure.localized(locale), locale.serverError);
    });

    test('returns server failure message when message is present', () {
      const customMessage = 'Backend service temporarily unavailable';
      const failure = ServerFailure(message: customMessage);

      expect(failure.localized(locale), customMessage);
    });
  });
}

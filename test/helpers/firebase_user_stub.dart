import 'package:drop_volley/features/auth/data/models/user_model.dart';
import 'package:mocktail/mocktail.dart';

import '../mocks/firebase/mock_firebase.dart';
import 'test_data.dart';

abstract final class FirebaseUserStub {
  static void stub({
    required MockUser user,
    required MockUserMetadata metadata,
    required MockUserInfo provider,
    UserModel? model,
  }) {
    final data = model ?? TestData.userModel;

    when(() => user.uid).thenReturn(data.id);

    when(() => user.email).thenReturn(data.email);

    when(() => user.displayName).thenReturn(data.displayName);

    when(() => user.photoURL).thenReturn(data.photoUrl);

    when(() => user.emailVerified).thenReturn(data.isEmailVerified);

    when(() => user.metadata).thenReturn(metadata);

    when(() => metadata.creationTime).thenReturn(DateTime.fromMillisecondsSinceEpoch(data.createdAtMillis));

    when(() => provider.providerId).thenReturn(data.providerId);

    when(() => user.providerData).thenReturn([provider]);
  }
}

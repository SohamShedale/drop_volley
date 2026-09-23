import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:mocktail/mocktail.dart';

class MockUser extends Mock implements fb.User {}

class MockUserMetadata extends Mock implements fb.UserMetadata {}

class MockUserInfo extends Mock implements fb.UserInfo {}

import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

/// Helper to generate a cryptographically secure random nonce string
String generateNonceForApple([int length = 32]) {
  const charset = '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
  final random = Random.secure();
  return List.generate(length, (_) => charset[random.nextInt(charset.length)]).join();
}

/// Helper to compute the SHA-256 hash of a raw string
String sha256ofString(String input) {
  final bytes = utf8.encode(input);
  final digest = sha256.convert(bytes);
  return digest.toString();
}

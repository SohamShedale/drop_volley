import 'package:drop_volley/features/matches/data/models/match_model.dart';

abstract interface class LiveMatchesDatasource {
  Stream<MatchModel> get stream;

  Future<void> connect({String? tournamentKey, String? matchKey, String? playerKey});

  Future<void> disconnect();

  Future<void> dispose();

  bool get isConnected;
}

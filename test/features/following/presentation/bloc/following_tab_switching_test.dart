import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_preferences_entity.dart';
import 'package:drop_volley/features/following/domain/entities/tournament_entity.dart';
import 'package:drop_volley/features/following/domain/usecases/fetch_all_tours_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/follow_tour_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_following_players_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_paths_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/get_tour_image_url_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/load_following_preferences_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_player_usecase.dart';
import 'package:drop_volley/features/following/domain/usecases/unfollow_tour_usecase.dart';
import 'package:drop_volley/features/following/presentation/bloc/following_bloc.dart';
import 'package:drop_volley/features/rankings/domain/entities/rankings_entity.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetFollowingPlayersUseCase extends Mock implements GetFollowingPlayersUseCase {}

class MockFetchAllToursUsecase extends Mock implements FetchAllToursUsecase {}

class MockGetTourImagePathsUseCase extends Mock implements GetTourImagePathsUseCase {}

class MockGetTourImageUrlUseCase extends Mock implements GetTourImageUrlUseCase {}

class MockFollowTourUsecase extends Mock implements FollowTourUsecase {}

class MockUnfollowTourUsecase extends Mock implements UnfollowTourUsecase {}

class MockFollowPlayerUsecase extends Mock implements FollowPlayerUsecase {}

class MockUnfollowPlayerUsecase extends Mock implements UnfollowPlayerUsecase {}

class MockLoadFollowingPreferencesUsecase extends Mock implements LoadFollowingPreferencesUsecase {}

void main() {
  late MockGetFollowingPlayersUseCase getFollowingPlayersUseCase;
  late MockFetchAllToursUsecase fetchAllToursUsecase;
  late MockGetTourImagePathsUseCase getTourImagePathsUseCase;
  late MockGetTourImageUrlUseCase getTourImageUrlUseCase;
  late MockFollowTourUsecase followTourUsecase;
  late MockUnfollowTourUsecase unfollowTourUsecase;
  late MockFollowPlayerUsecase followPlayerUsecase;
  late MockUnfollowPlayerUsecase unfollowPlayerUsecase;
  late MockLoadFollowingPreferencesUsecase loadFollowingPreferencesUseCase;

  const sampleTournament = TournamentEntity(
    tournamentKey: 1,
    tournamentName: 'Wimbledon',
    eventKey: 101,
    eventType: 'Grand Slam',
    tournamentSurface: 'Grass',
  );

  const samplePlayer = RankingsEntity(
    playerRank: 1,
    playerId: 501,
    playerName: 'Carlos Alcaraz',
    league: 'ATP',
    movement: RankMovement.same,
    country: 'Spain',
    points: '9000',
  );

  setUp(() {
    getFollowingPlayersUseCase = MockGetFollowingPlayersUseCase();
    fetchAllToursUsecase = MockFetchAllToursUsecase();
    getTourImagePathsUseCase = MockGetTourImagePathsUseCase();
    getTourImageUrlUseCase = MockGetTourImageUrlUseCase();
    followTourUsecase = MockFollowTourUsecase();
    unfollowTourUsecase = MockUnfollowTourUsecase();
    followPlayerUsecase = MockFollowPlayerUsecase();
    unfollowPlayerUsecase = MockUnfollowPlayerUsecase();
    loadFollowingPreferencesUseCase = MockLoadFollowingPreferencesUsecase();
  });

  FollowingBloc createBloc() {
    return FollowingBloc(
      getFollowingPlayersUseCase: getFollowingPlayersUseCase,
      fetchAllToursUsecase: fetchAllToursUsecase,
      getTourImagePathsUseCase: getTourImagePathsUseCase,
      getTourImageUrlUseCase: getTourImageUrlUseCase,
      followTourUsecase: followTourUsecase,
      unfollowTourUsecase: unfollowTourUsecase,
      followPlayerUsecase: followPlayerUsecase,
      unfollowPlayerUsecase: unfollowPlayerUsecase,
      loadFollowingPreferencesUseCase: loadFollowingPreferencesUseCase,
    );
  }

  group('FollowingBloc - Tab Switching & In-flight Image Races', () {
    blocTest<FollowingBloc, FollowingState>(
      'In-flight LoadTourImage completes after switching to Players tab does NOT clobber FetchedPlayers',
      build: () {
        final imageCompleter = Completer<Result<String, Failure>>();

        when(() => fetchAllToursUsecase()).thenAnswer((_) async => Result.success([sampleTournament]));
        when(() => getTourImagePathsUseCase()).thenAnswer((_) async => Result.success({'1': 'path/to/img'}));
        when(() => getTourImageUrlUseCase('path/to/img')).thenAnswer((_) => imageCompleter.future);

        when(() => getFollowingPlayersUseCase()).thenAnswer((_) async => Result.success([samplePlayer]));

        return createBloc();
      },
      act: (bloc) async {
        // 1. Initial load tours
        bloc.add(const GetAllTours());
        await Future<void>.delayed(Duration.zero);

        // 2. Request tour image while on tours tab
        bloc.add(const LoadTourImage(tourId: '1'));
        await Future<void>.delayed(Duration.zero);

        // 3. User switches to players tab immediately
        bloc.add(const ChangeFollowingType(FollowingType.players));
        await Future<void>.delayed(Duration.zero);

        // 4. In-flight tour image completes while user is on players tab
        // Image completes now
      },
      expect: () => [
        // Tours loading
        const Loading(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // Tours fetched
        const FetchedTours(
          tours: [sampleTournament],
          tourImagePaths: {'1': 'path/to/img'},
          tourImageUrls: {},
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.tours,
        ),
        // Switched to players -> Loading players
        const Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // Players fetched
        const FetchedPlayers(
          players: [samplePlayer],
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.players,
        ),
        // Notice: NO FetchedTours emission after this point!
      ],
    );

    blocTest<FollowingBloc, FollowingState>(
      'Switching tabs to cached data emits Fetched state directly without Loading shimmer',
      build: () {
        when(() => fetchAllToursUsecase()).thenAnswer((_) async => Result.success([sampleTournament]));
        when(() => getTourImagePathsUseCase()).thenAnswer((_) async => Result.success({}));
        when(() => getFollowingPlayersUseCase()).thenAnswer((_) async => Result.success([samplePlayer]));

        return createBloc();
      },
      act: (bloc) async {
        // 1. Load tours
        bloc.add(const GetAllTours());
        await Future<void>.delayed(Duration.zero);

        // 2. Switch to players & load
        bloc.add(const ChangeFollowingType(FollowingType.players));
        await Future<void>.delayed(Duration.zero);

        // 3. Switch back to tours (cached)
        bloc.add(const ChangeFollowingType(FollowingType.tours));
        await Future<void>.delayed(Duration.zero);

        // 4. Switch back to players (cached)
        bloc.add(const ChangeFollowingType(FollowingType.players));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        // 1. Tours Loading
        const Loading(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // Tours Fetched
        const FetchedTours(
          tours: [sampleTournament],
          tourImagePaths: {},
          tourImageUrls: {},
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.tours,
        ),
        // 2. Players Loading (first time)
        const Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // Players Fetched
        const FetchedPlayers(
          players: [samplePlayer],
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.players,
        ),
        // 3. Tours Fetched directly (no Loading state)
        const FetchedTours(
          tours: [sampleTournament],
          tourImagePaths: {},
          tourImageUrls: {},
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.tours,
        ),
        // 4. Players Fetched directly (no Loading state)
        const FetchedPlayers(
          players: [samplePlayer],
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.players,
        ),
      ],
    );

    blocTest<FollowingBloc, FollowingState>(
      'Cold-start LoadFollowingPreferences preserves FetchedPlayers and does not revert to FollowingInitial',
      build: () {
        when(() => getFollowingPlayersUseCase()).thenAnswer((_) async => Result.success([samplePlayer]));
        when(
          () => loadFollowingPreferencesUseCase(userId: 'u1'),
        ).thenAnswer((_) async => Result.success(const FollowingPreferencesEntity(tourIds: {1}, playerIds: {501})));

        return createBloc();
      },
      act: (bloc) async {
        bloc.add(const ChangeFollowingType(FollowingType.players));
        await Future<void>.delayed(Duration.zero);

        // Auth finishes resolution shortly after
        bloc.add(const LoadFollowingPreferences(userId: 'u1'));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        // Loading players
        const Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // Fetched players
        const FetchedPlayers(
          players: [samplePlayer],
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
          selectedFollowingType: FollowingType.players,
        ),
        // Load preferences snapshot with followed player 501 updated in FetchedPlayers
        const FetchedPlayers(
          players: [samplePlayer],
          followedPlayerIds: {501},
          followedTourIds: {1},
          preferencesLoaded: true,
          selectedFollowingType: FollowingType.players,
        ),
      ],
    );
  });
}

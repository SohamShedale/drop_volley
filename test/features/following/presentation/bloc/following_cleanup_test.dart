import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:drop_volley/core/constants/app_enums.dart';
import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/features/following/domain/entities/following_preferences_entity.dart';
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

  group('FollowingBloc - Session Cleanup & Multi-User Isolation', () {
    const user1Id = 'user_1';
    const user2Id = 'user_2';

    final user1Prefs = FollowingPreferencesEntity(tourIds: const {10, 20}, playerIds: const {100, 200});

    final user2Prefs = FollowingPreferencesEntity(tourIds: const {30}, playerIds: const {300});

    blocTest<FollowingBloc, FollowingState>(
      'ClearFollowingPreferences completely resets in-memory preferences and state',
      build: () {
        when(
          () => loadFollowingPreferencesUseCase(userId: user1Id),
        ).thenAnswer((_) async => Result.success(user1Prefs));
        return createBloc();
      },
      act: (bloc) async {
        bloc.add(const LoadFollowingPreferences(userId: user1Id));
        await Future<void>.delayed(Duration.zero);
        bloc.add(const ClearFollowingPreferences());
      },
      expect: () => [
        // 1. Initial snapshot emitted during LoadFollowingPreferences when user switches
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // 2. User 1 preferences loaded
        FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: user1Prefs.playerIds,
          followedTourIds: user1Prefs.tourIds,
          preferencesLoaded: true,
        ),
        // 3. ClearFollowingPreferences called on logout / account deletion
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
      ],
    );

    blocTest<FollowingBloc, FollowingState>(
      'User 2 login immediately wipes User 1 preferences from state before User 2 preferences finish loading',
      build: () {
        final completer = Completer<Result<FollowingPreferencesEntity, Failure>>();

        when(
          () => loadFollowingPreferencesUseCase(userId: user1Id),
        ).thenAnswer((_) async => Result.success(user1Prefs));

        when(() => loadFollowingPreferencesUseCase(userId: user2Id)).thenAnswer((_) => completer.future);

        return createBloc();
      },
      act: (bloc) async {
        // User 1 logs in and loads preferences
        bloc.add(const LoadFollowingPreferences(userId: user1Id));
        await Future<void>.delayed(Duration.zero);

        // User 2 logs in immediately without calling ClearFollowingPreferences
        bloc.add(const LoadFollowingPreferences(userId: user2Id));
      },
      expect: () => [
        // Initial snapshot for user 1
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // User 1 preferences loaded
        FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: user1Prefs.playerIds,
          followedTourIds: user1Prefs.tourIds,
          preferencesLoaded: true,
        ),
        // User 2 switch immediately wipes followed IDs from state
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
      ],
    );

    late Completer<Result<FollowingPreferencesEntity, Failure>> preferencesCompleter;
    blocTest<FollowingBloc, FollowingState>(
      'In-flight preferences request for User 1 is dropped if user logs out before it completes',
      build: () {
        preferencesCompleter = Completer<Result<FollowingPreferencesEntity, Failure>>();
        when(() => loadFollowingPreferencesUseCase(userId: user1Id)).thenAnswer((_) => preferencesCompleter.future);
        return createBloc();
      },
      act: (bloc) async {
        // Start loading for User 1
        bloc.add(const LoadFollowingPreferences(userId: user1Id));
        await Future<void>.delayed(Duration.zero);

        // User logs out before response arrives
        bloc.add(const ClearFollowingPreferences());
        await Future<void>.delayed(Duration.zero);

        // Delayed response finally arrives for User 1
        preferencesCompleter.complete(Result.success(user1Prefs));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        // Cleared on logout — stale response is completely dropped!
        FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
      ],
    );

    late Completer<Result<List<RankingsEntity>, Failure>> playersCompleter;
    blocTest<FollowingBloc, FollowingState>(
      'in-flight catalogue request cannot emit after logout',
      build: () {
        playersCompleter = Completer<Result<List<RankingsEntity>, Failure>>();
        when(() => getFollowingPlayersUseCase()).thenAnswer((_) => playersCompleter.future);
        return createBloc();
      },
      act: (bloc) async {
        bloc.add(const GetAllPlayers());
        await Future<void>.delayed(Duration.zero);
        bloc.add(const ClearFollowingPreferences());
        await Future<void>.delayed(Duration.zero);
        playersCompleter.complete(const Success<List<RankingsEntity>, Failure>([]));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => const [
        Loading(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        FollowingInitial(
          selectedFollowingType: FollowingType.players,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
      ],
    );

    blocTest<FollowingBloc, FollowingState>(
      'Full lifecycle: User 1 logs in -> logs out -> User 2 logs in with separate data',
      build: () {
        when(
          () => loadFollowingPreferencesUseCase(userId: user1Id),
        ).thenAnswer((_) async => Result.success(user1Prefs));

        when(
          () => loadFollowingPreferencesUseCase(userId: user2Id),
        ).thenAnswer((_) async => Result.success(user2Prefs));

        return createBloc();
      },
      act: (bloc) async {
        // 1. User 1 logs in
        bloc.add(const LoadFollowingPreferences(userId: user1Id));
        await Future<void>.delayed(Duration.zero);

        // 2. User 1 logs out
        bloc.add(const ClearFollowingPreferences());
        await Future<void>.delayed(Duration.zero);

        // 3. User 2 logs in
        bloc.add(const LoadFollowingPreferences(userId: user2Id));
        await Future<void>.delayed(Duration.zero);
      },
      expect: () => [
        // User 1 start snapshot
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // User 1 loaded
        FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: user1Prefs.playerIds,
          followedTourIds: user1Prefs.tourIds,
          preferencesLoaded: true,
        ),
        // User 1 cleared on logout
        const FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: {},
          followedTourIds: {},
          preferencesLoaded: false,
        ),
        // User 2 loaded with only User 2's preferences
        FollowingInitial(
          selectedFollowingType: FollowingType.tours,
          followedPlayerIds: user2Prefs.playerIds,
          followedTourIds: user2Prefs.tourIds,
          preferencesLoaded: true,
        ),
      ],
    );
  });
}

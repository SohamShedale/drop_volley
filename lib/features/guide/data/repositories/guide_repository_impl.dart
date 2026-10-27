import 'package:drop_volley/core/errors/failure.dart';
import 'package:drop_volley/core/network/result.dart';
import 'package:drop_volley/core/network/safe_call.dart';
import 'package:drop_volley/features/guide/data/datasources/guide_remote_datasource.dart';
import 'package:drop_volley/features/guide/data/mapper/guide_model_mapper.dart';
import 'package:drop_volley/features/guide/domain/entities/guide_entity.dart';
import 'package:drop_volley/features/guide/domain/repositories/guide_repository.dart';

class GuideRepositoryImpl implements GuideRepository {
  const GuideRepositoryImpl({required this._remoteDatasource});

  final GuideRemoteDatasource _remoteDatasource;

  @override
  Future<Result<GuideEntity, Failure>> fetchTennisGuide() {
    return safeCall(() async {
      final result = await _remoteDatasource.fetchTennisGuide();
      return result.toEntity();
    });
  }
}

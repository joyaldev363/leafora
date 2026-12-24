import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

class GetProfileStatsUseCase {
  const GetProfileStatsUseCase(this._repository);

  final ProfileRepository _repository;

  Future<ProfileStatsEntity> call() => _repository.getProfileStats();
}

import '../repositories/home_repository.dart';

/// Use case that toggles completion of a care task.
class CompleteCareTaskUseCase {
  const CompleteCareTaskUseCase(this._repository);

  final HomeRepository _repository;

  Future<void> call({required String taskId, required bool isCompleted}) async {
    return _repository.completeCareTask(taskId, isCompleted);
  }
}

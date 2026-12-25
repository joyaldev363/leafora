import 'dart:io';
import '../repositories/profile_repository.dart';

class UploadProfileImageUseCase {
  const UploadProfileImageUseCase(this._repository);

  final ProfileRepository _repository;

  Future<String> call(File file) => _repository.uploadProfileImage(file);
}

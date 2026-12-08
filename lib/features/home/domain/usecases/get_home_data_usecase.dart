import 'package:booking_system_ui/core/errors/failure.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import '../entities/home_item_entity.dart';
import '../repositories/home_repository.dart';

@lazySingleton
class GetHomeDataUseCase {
  final HomeRepository repository;

  const GetHomeDataUseCase(this.repository);

  Future<Either<Failure, List<HomeItemEntity>>> call({
    String? city,
    String? type,
  }) {
    return repository.getHomeItems(city: city, type: type);
  }
}

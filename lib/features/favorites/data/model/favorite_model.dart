import 'package:clean_architecture_bloc_pattern/features/favorites/domain/entity/favorite_entity.dart';
import 'package:dart_mappable/dart_mappable.dart';

part 'favorite_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class FavoriteModel extends FavoriteEntity with FavoriteModelMappable {
  FavoriteModel({
    required super.id,
    required super.userId,
    required super.songId,
    super.createdAt, required super.artist, required super.title, super.coverUrl
  });
}

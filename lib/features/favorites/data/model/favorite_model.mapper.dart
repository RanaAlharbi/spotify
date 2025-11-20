// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'favorite_model.dart';

class FavoriteModelMapper extends ClassMapperBase<FavoriteModel> {
  FavoriteModelMapper._();

  static FavoriteModelMapper? _instance;
  static FavoriteModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = FavoriteModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'FavoriteModel';

  static String _$id(FavoriteModel v) => v.id;
  static const Field<FavoriteModel, String> _f$id = Field('id', _$id);
  static String _$userId(FavoriteModel v) => v.userId;
  static const Field<FavoriteModel, String> _f$userId = Field(
    'userId',
    _$userId,
    key: r'user_id',
  );
  static String _$songId(FavoriteModel v) => v.songId;
  static const Field<FavoriteModel, String> _f$songId = Field(
    'songId',
    _$songId,
    key: r'song_id',
  );
  static DateTime? _$createdAt(FavoriteModel v) => v.createdAt;
  static const Field<FavoriteModel, DateTime> _f$createdAt = Field(
    'createdAt',
    _$createdAt,
    key: r'created_at',
    opt: true,
  );
  static String? _$artist(FavoriteModel v) => v.artist;
  static const Field<FavoriteModel, String> _f$artist = Field(
    'artist',
    _$artist,
  );
  static String? _$title(FavoriteModel v) => v.title;
  static const Field<FavoriteModel, String> _f$title = Field('title', _$title);
  static String? _$coverUrl(FavoriteModel v) => v.coverUrl;
  static const Field<FavoriteModel, String> _f$coverUrl = Field(
    'coverUrl',
    _$coverUrl,
    key: r'cover_url',
    opt: true,
  );

  @override
  final MappableFields<FavoriteModel> fields = const {
    #id: _f$id,
    #userId: _f$userId,
    #songId: _f$songId,
    #createdAt: _f$createdAt,
    #artist: _f$artist,
    #title: _f$title,
    #coverUrl: _f$coverUrl,
  };

  static FavoriteModel _instantiate(DecodingData data) {
    return FavoriteModel(
      id: data.dec(_f$id),
      userId: data.dec(_f$userId),
      songId: data.dec(_f$songId),
      createdAt: data.dec(_f$createdAt),
      artist: data.dec(_f$artist),
      title: data.dec(_f$title),
      coverUrl: data.dec(_f$coverUrl),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static FavoriteModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<FavoriteModel>(map);
  }

  static FavoriteModel fromJson(String json) {
    return ensureInitialized().decodeJson<FavoriteModel>(json);
  }
}

mixin FavoriteModelMappable {
  String toJson() {
    return FavoriteModelMapper.ensureInitialized().encodeJson<FavoriteModel>(
      this as FavoriteModel,
    );
  }

  Map<String, dynamic> toMap() {
    return FavoriteModelMapper.ensureInitialized().encodeMap<FavoriteModel>(
      this as FavoriteModel,
    );
  }

  FavoriteModelCopyWith<FavoriteModel, FavoriteModel, FavoriteModel>
  get copyWith => _FavoriteModelCopyWithImpl<FavoriteModel, FavoriteModel>(
    this as FavoriteModel,
    $identity,
    $identity,
  );
  @override
  String toString() {
    return FavoriteModelMapper.ensureInitialized().stringifyValue(
      this as FavoriteModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return FavoriteModelMapper.ensureInitialized().equalsValue(
      this as FavoriteModel,
      other,
    );
  }

  @override
  int get hashCode {
    return FavoriteModelMapper.ensureInitialized().hashValue(
      this as FavoriteModel,
    );
  }
}

extension FavoriteModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, FavoriteModel, $Out> {
  FavoriteModelCopyWith<$R, FavoriteModel, $Out> get $asFavoriteModel =>
      $base.as((v, t, t2) => _FavoriteModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class FavoriteModelCopyWith<$R, $In extends FavoriteModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? id,
    String? userId,
    String? songId,
    DateTime? createdAt,
    String? artist,
    String? title,
    String? coverUrl,
  });
  FavoriteModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _FavoriteModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, FavoriteModel, $Out>
    implements FavoriteModelCopyWith<$R, FavoriteModel, $Out> {
  _FavoriteModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<FavoriteModel> $mapper =
      FavoriteModelMapper.ensureInitialized();
  @override
  $R call({
    String? id,
    String? userId,
    String? songId,
    Object? createdAt = $none,
    Object? artist = $none,
    Object? title = $none,
    Object? coverUrl = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (userId != null) #userId: userId,
      if (songId != null) #songId: songId,
      if (createdAt != $none) #createdAt: createdAt,
      if (artist != $none) #artist: artist,
      if (title != $none) #title: title,
      if (coverUrl != $none) #coverUrl: coverUrl,
    }),
  );
  @override
  FavoriteModel $make(CopyWithData data) => FavoriteModel(
    id: data.get(#id, or: $value.id),
    userId: data.get(#userId, or: $value.userId),
    songId: data.get(#songId, or: $value.songId),
    createdAt: data.get(#createdAt, or: $value.createdAt),
    artist: data.get(#artist, or: $value.artist),
    title: data.get(#title, or: $value.title),
    coverUrl: data.get(#coverUrl, or: $value.coverUrl),
  );

  @override
  FavoriteModelCopyWith<$R2, FavoriteModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _FavoriteModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


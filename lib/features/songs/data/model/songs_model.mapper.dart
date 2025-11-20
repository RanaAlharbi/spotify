// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'songs_model.dart';

class SongModelMapper extends ClassMapperBase<SongModel> {
  SongModelMapper._();

  static SongModelMapper? _instance;
  static SongModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = SongModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'SongModel';

  static String _$id(SongModel v) => v.id;
  static const Field<SongModel, String> _f$id = Field('id', _$id);
  static String _$title(SongModel v) => v.title;
  static const Field<SongModel, String> _f$title = Field('title', _$title);
  static String _$artist(SongModel v) => v.artist;
  static const Field<SongModel, String> _f$artist = Field('artist', _$artist);
  static String? _$audioUrl(SongModel v) => v.audioUrl;
  static const Field<SongModel, String> _f$audioUrl = Field(
    'audioUrl',
    _$audioUrl,
    opt: true,
  );
  static String? _$album(SongModel v) => v.album;
  static const Field<SongModel, String> _f$album = Field(
    'album',
    _$album,
    opt: true,
  );
  static String? _$coverUrl(SongModel v) => v.coverUrl;
  static const Field<SongModel, String> _f$coverUrl = Field(
    'coverUrl',
    _$coverUrl,
    key: r'cover_url',
    opt: true,
  );
  static String? _$genre(SongModel v) => v.genre;
  static const Field<SongModel, String> _f$genre = Field(
    'genre',
    _$genre,
    opt: true,
  );

  @override
  final MappableFields<SongModel> fields = const {
    #id: _f$id,
    #title: _f$title,
    #artist: _f$artist,
    #audioUrl: _f$audioUrl,
    #album: _f$album,
    #coverUrl: _f$coverUrl,
    #genre: _f$genre,
  };

  static SongModel _instantiate(DecodingData data) {
    return SongModel(
      id: data.dec(_f$id),
      title: data.dec(_f$title),
      artist: data.dec(_f$artist),
      audioUrl: data.dec(_f$audioUrl),
      album: data.dec(_f$album),
      coverUrl: data.dec(_f$coverUrl),
      genre: data.dec(_f$genre),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static SongModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<SongModel>(map);
  }

  static SongModel fromJson(String json) {
    return ensureInitialized().decodeJson<SongModel>(json);
  }
}

mixin SongModelMappable {
  String toJson() {
    return SongModelMapper.ensureInitialized().encodeJson<SongModel>(
      this as SongModel,
    );
  }

  Map<String, dynamic> toMap() {
    return SongModelMapper.ensureInitialized().encodeMap<SongModel>(
      this as SongModel,
    );
  }

  SongModelCopyWith<SongModel, SongModel, SongModel> get copyWith =>
      _SongModelCopyWithImpl<SongModel, SongModel>(
        this as SongModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return SongModelMapper.ensureInitialized().stringifyValue(
      this as SongModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return SongModelMapper.ensureInitialized().equalsValue(
      this as SongModel,
      other,
    );
  }

  @override
  int get hashCode {
    return SongModelMapper.ensureInitialized().hashValue(this as SongModel);
  }
}

extension SongModelValueCopy<$R, $Out> on ObjectCopyWith<$R, SongModel, $Out> {
  SongModelCopyWith<$R, SongModel, $Out> get $asSongModel =>
      $base.as((v, t, t2) => _SongModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class SongModelCopyWith<$R, $In extends SongModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    String? id,
    String? title,
    String? artist,
    String? audioUrl,
    String? album,
    String? coverUrl,
    String? genre,
  });
  SongModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _SongModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, SongModel, $Out>
    implements SongModelCopyWith<$R, SongModel, $Out> {
  _SongModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<SongModel> $mapper =
      SongModelMapper.ensureInitialized();
  @override
  $R call({
    String? id,
    String? title,
    String? artist,
    Object? audioUrl = $none,
    Object? album = $none,
    Object? coverUrl = $none,
    Object? genre = $none,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (title != null) #title: title,
      if (artist != null) #artist: artist,
      if (audioUrl != $none) #audioUrl: audioUrl,
      if (album != $none) #album: album,
      if (coverUrl != $none) #coverUrl: coverUrl,
      if (genre != $none) #genre: genre,
    }),
  );
  @override
  SongModel $make(CopyWithData data) => SongModel(
    id: data.get(#id, or: $value.id),
    title: data.get(#title, or: $value.title),
    artist: data.get(#artist, or: $value.artist),
    audioUrl: data.get(#audioUrl, or: $value.audioUrl),
    album: data.get(#album, or: $value.album),
    coverUrl: data.get(#coverUrl, or: $value.coverUrl),
    genre: data.get(#genre, or: $value.genre),
  );

  @override
  SongModelCopyWith<$R2, SongModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _SongModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


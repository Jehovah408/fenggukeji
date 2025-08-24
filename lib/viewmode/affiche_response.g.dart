// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'affiche_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AfficheResponse _$AfficheResponseFromJson(Map<String, dynamic> json) =>
    AfficheResponse(
      code: (json['code'] as num?)?.toInt(),
      msg: json['msg'] as String?,
      time: json['time'] as String?,
      data:
          json['data'] == null
              ? null
              : Data.fromJson(json['data'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AfficheResponseToJson(AfficheResponse instance) =>
    <String, dynamic>{
      'code': instance.code,
      'msg': instance.msg,
      'time': instance.time,
      'data': instance.data,
    };

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  total: (json['total'] as num?)?.toInt(),
  perPage: json['per_page'],
  currentPage: (json['current_page'] as num?)?.toInt(),
  lastPage: (json['last_page'] as num?)?.toInt(),
  data:
      (json['data'] as List<dynamic>?)
          ?.map((e) => Data1.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'total': instance.total,
  'per_page': instance.perPage,
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'data': instance.data,
};

Data1 _$Data1FromJson(Map<String, dynamic> json) => Data1(
  id: (json['id'] as num?)?.toInt(),
  image: json['image'] as String?,
  title: json['title'] as String?,
  createtime: (json['createtime'] as num?)?.toInt(),
  type: json['type'] as String?,
  url: json['url'] as String?,
  afficheType: json['affiche_type'] as String?,
);

Map<String, dynamic> _$Data1ToJson(Data1 instance) => <String, dynamic>{
  'id': instance.id,
  'image': instance.image,
  'title': instance.title,
  'createtime': instance.createtime,
  'type': instance.type,
  'url': instance.url,
  'affiche_type': instance.afficheType,
};

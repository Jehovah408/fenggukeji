
import 'package:json_annotation/json_annotation.dart';
part 'affiche_response.g.dart';

@JsonSerializable()
class AfficheResponse {
  @JsonKey(name: 'code')
  int? code;
  @JsonKey(name: 'msg')
  String? msg;
  @JsonKey(name: 'time')
  String? time;
  @JsonKey(name: 'data')
  Data? data;

  AfficheResponse({this.code, this.msg, this.time, this.data});

  factory AfficheResponse.fromJson(Map<String, dynamic> json) => _$AfficheResponseFromJson(json);

  static List<AfficheResponse> fromList(List<Map<String, dynamic>> list) {
    return list.map(AfficheResponse.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$AfficheResponseToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: 'total')
  int? total;
  @JsonKey(name: 'per_page')
  String? perPage;
  @JsonKey(name: 'current_page')
  int? currentPage;
  @JsonKey(name: 'last_page')
  int? lastPage;
  @JsonKey(name: 'data')
  List<Data1>? data;

  Data({this.total, this.perPage, this.currentPage, this.lastPage, this.data});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  static List<Data> fromList(List<Map<String, dynamic>> list) {
    return list.map(Data.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Data1 {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'image')
  String? image;
  @JsonKey(name: 'title')
  String? title;
  @JsonKey(name: 'createtime')
  int? createtime;
  @JsonKey(name: 'type')
  String? type;
  @JsonKey(name: 'url')
  String? url;
  @JsonKey(name: 'affiche_type')
  String? afficheType;

  Data1({this.id, this.image, this.title, this.createtime, this.type, this.url, this.afficheType});

  factory Data1.fromJson(Map<String, dynamic> json) => _$Data1FromJson(json);

  static List<Data1> fromList(List<Map<String, dynamic>> list) {
    return list.map(Data1.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$Data1ToJson(this);
}
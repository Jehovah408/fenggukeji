
import 'package:json_annotation/json_annotation.dart';
part 'market_item_detail_response.g.dart';

@JsonSerializable()
class MarketItemDetailResponse {
  @JsonKey(name: 'code')
  int? code;
  @JsonKey(name: 'msg')
  String? msg;
  @JsonKey(name: 'time')
  String? time;
  @JsonKey(name: 'data')
  Data? data;

  MarketItemDetailResponse({this.code, this.msg, this.time, this.data});

  factory MarketItemDetailResponse.fromJson(Map<String, dynamic> json) => _$MarketItemDetailResponseFromJson(json);

  static List<MarketItemDetailResponse> fromList(List<Map<String, dynamic>> list) {
    return list.map(MarketItemDetailResponse.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$MarketItemDetailResponseToJson(this);
}

@JsonSerializable()
class Data {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'issuer_id')
  int? issuerId;
  @JsonKey(name: 'flux')
  int? flux;
  @JsonKey(name: 'face_status')
  int? faceStatus;
  @JsonKey(name: 'series_id')
  int? seriesId;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'introduce_image')
  String? introduceImage;
  @JsonKey(name: 'main_image')
  String? mainImage;
  @JsonKey(name: 'total_num')
  int? totalNum;
  @JsonKey(name: 'price')
  int? price;
  @JsonKey(name: 'sale_total_num')
  int? saleTotalNum;
  @JsonKey(name: 'release_time')
  int? releaseTime;
  @JsonKey(name: 'ant_chain')
  dynamic antChain;
  @JsonKey(name: 'purchasing_num')
  int? purchasingNum;
  @JsonKey(name: 'buyneed')
  dynamic buyneed;
  @JsonKey(name: 'listimg')
  String? listimg;
  @JsonKey(name: 'soldout')
  int? soldout;
  @JsonKey(name: '3d_url_type')
  String? dUrlType;
  @JsonKey(name: '3d_url')
  String? dUrl;
  @JsonKey(name: 'purchase_information')
  String? purchaseInformation;
  @JsonKey(name: 'batch_pay')
  int? batchPay;
  @JsonKey(name: 'batch_pay_num')
  int? batchPayNum;
  @JsonKey(name: 'collection_level')
  String? collectionLevel;
  @JsonKey(name: 'is_img_diff')
  int? isImgDiff;
  @JsonKey(name: 'reprice_limit')
  String? repriceLimit;
  @JsonKey(name: 'is_like')
  int? isLike;
  @JsonKey(name: 'sell')
  int? sell;
  @JsonKey(name: 'is_has')
  int? isHas;
  @JsonKey(name: 'yibao_count')
  int? yibaoCount;
  @JsonKey(name: 'huifu_count')
  int? huifuCount;
  @JsonKey(name: 'buy')
  int? buy;
  @JsonKey(name: 'll_count')
  int? llCount;
  @JsonKey(name: 'batch_sell')
  int? batchSell;
  @JsonKey(name: 'key')
  String? key;
  @JsonKey(name: 'prepaymen_pay')
  int? prepaymenPay;
  @JsonKey(name: 'max_price')
  int? maxPrice;
  @JsonKey(name: 'hot_count')
  int? hotCount;
  @JsonKey(name: 'issuer')
  dynamic issuer;
  @JsonKey(name: 'series')
  Series? series;
  @JsonKey(name: 'batch')
  dynamic batch;

  Data({this.id, this.issuerId, this.flux, this.faceStatus, this.seriesId, this.name, this.introduceImage, this.mainImage, this.totalNum, this.price, this.saleTotalNum, this.releaseTime, this.antChain, this.purchasingNum, this.buyneed, this.listimg, this.soldout, this.dUrlType, this.dUrl, this.purchaseInformation, this.batchPay, this.batchPayNum, this.collectionLevel, this.isImgDiff, this.repriceLimit, this.isLike, this.sell, this.isHas, this.yibaoCount, this.huifuCount, this.buy, this.llCount, this.batchSell, this.key, this.prepaymenPay, this.maxPrice, this.hotCount, this.issuer, this.series, this.batch});

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  static List<Data> fromList(List<Map<String, dynamic>> list) {
    return list.map(Data.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable()
class Series {
  @JsonKey(name: 'id')
  int? id;
  @JsonKey(name: 'name')
  String? name;
  @JsonKey(name: 'pattern')
  int? pattern;
  @JsonKey(name: 'resale_put_start_time')
  String? resalePutStartTime;
  @JsonKey(name: 'resale_put_end_time')
  String? resalePutEndTime;
  @JsonKey(name: 'resale_buy_start_time')
  String? resaleBuyStartTime;
  @JsonKey(name: 'resale_buy_end_time')
  String? resaleBuyEndTime;
  @JsonKey(name: 'resale_status')
  int? resaleStatus;

  Series({this.id, this.name, this.pattern, this.resalePutStartTime, this.resalePutEndTime, this.resaleBuyStartTime, this.resaleBuyEndTime, this.resaleStatus});

  factory Series.fromJson(Map<String, dynamic> json) => _$SeriesFromJson(json);

  static List<Series> fromList(List<Map<String, dynamic>> list) {
    return list.map(Series.fromJson).toList();
  }

  Map<String, dynamic> toJson() => _$SeriesToJson(this);
}
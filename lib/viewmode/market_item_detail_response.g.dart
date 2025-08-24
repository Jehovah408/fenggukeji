// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'market_item_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarketItemDetailResponse _$MarketItemDetailResponseFromJson(
  Map<String, dynamic> json,
) => MarketItemDetailResponse(
  code: (json['code'] as num?)?.toInt(),
  msg: json['msg'] as String?,
  time: json['time'] as String?,
  data:
      json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
);

Map<String, dynamic> _$MarketItemDetailResponseToJson(
  MarketItemDetailResponse instance,
) => <String, dynamic>{
  'code': instance.code,
  'msg': instance.msg,
  'time': instance.time,
  'data': instance.data,
};

Data _$DataFromJson(Map<String, dynamic> json) => Data(
  id: (json['id'] as num?)?.toInt(),
  issuerId: (json['issuer_id'] as num?)?.toInt(),
  flux: (json['flux'] as num?)?.toInt(),
  faceStatus: (json['face_status'] as num?)?.toInt(),
  seriesId: (json['series_id'] as num?)?.toInt(),
  name: json['name'] as String?,
  introduceImage: json['introduce_image'] as String?,
  mainImage: json['main_image'] as String?,
  totalNum: (json['total_num'] as num?)?.toInt(),
  price: (json['price'] as num?)?.toInt(),
  saleTotalNum: (json['sale_total_num'] as num?)?.toInt(),
  releaseTime: (json['release_time'] as num?)?.toInt(),
  antChain: json['ant_chain'],
  purchasingNum: (json['purchasing_num'] as num?)?.toInt(),
  buyneed: json['buyneed'],
  listimg: json['listimg'] as String?,
  soldout: (json['soldout'] as num?)?.toInt(),
  dUrlType: json['3d_url_type'] as String?,
  dUrl: json['3d_url'] as String?,
  purchaseInformation: json['purchase_information'] as String?,
  batchPay: (json['batch_pay'] as num?)?.toInt(),
  batchPayNum: (json['batch_pay_num'] as num?)?.toInt(),
  collectionLevel: json['collection_level'] as String?,
  isImgDiff: (json['is_img_diff'] as num?)?.toInt(),
  repriceLimit: json['reprice_limit'] as String?,
  isLike: (json['is_like'] as num?)?.toInt(),
  sell: (json['sell'] as num?)?.toInt(),
  isHas: (json['is_has'] as num?)?.toInt(),
  yibaoCount: (json['yibao_count'] as num?)?.toInt(),
  huifuCount: (json['huifu_count'] as num?)?.toInt(),
  buy: (json['buy'] as num?)?.toInt(),
  llCount: (json['ll_count'] as num?)?.toInt(),
  batchSell: (json['batch_sell'] as num?)?.toInt(),
  key: json['key'] as String?,
  prepaymenPay: (json['prepaymen_pay'] as num?)?.toInt(),
  maxPrice: (json['max_price'] as num?)?.toInt(),
  hotCount: (json['hot_count'] as num?)?.toInt(),
  issuer: json['issuer'],
  series:
      json['series'] == null
          ? null
          : Series.fromJson(json['series'] as Map<String, dynamic>),
  batch: json['batch'],
);

Map<String, dynamic> _$DataToJson(Data instance) => <String, dynamic>{
  'id': instance.id,
  'issuer_id': instance.issuerId,
  'flux': instance.flux,
  'face_status': instance.faceStatus,
  'series_id': instance.seriesId,
  'name': instance.name,
  'introduce_image': instance.introduceImage,
  'main_image': instance.mainImage,
  'total_num': instance.totalNum,
  'price': instance.price,
  'sale_total_num': instance.saleTotalNum,
  'release_time': instance.releaseTime,
  'ant_chain': instance.antChain,
  'purchasing_num': instance.purchasingNum,
  'buyneed': instance.buyneed,
  'listimg': instance.listimg,
  'soldout': instance.soldout,
  '3d_url_type': instance.dUrlType,
  '3d_url': instance.dUrl,
  'purchase_information': instance.purchaseInformation,
  'batch_pay': instance.batchPay,
  'batch_pay_num': instance.batchPayNum,
  'collection_level': instance.collectionLevel,
  'is_img_diff': instance.isImgDiff,
  'reprice_limit': instance.repriceLimit,
  'is_like': instance.isLike,
  'sell': instance.sell,
  'is_has': instance.isHas,
  'yibao_count': instance.yibaoCount,
  'huifu_count': instance.huifuCount,
  'buy': instance.buy,
  'll_count': instance.llCount,
  'batch_sell': instance.batchSell,
  'key': instance.key,
  'prepaymen_pay': instance.prepaymenPay,
  'max_price': instance.maxPrice,
  'hot_count': instance.hotCount,
  'issuer': instance.issuer,
  'series': instance.series,
  'batch': instance.batch,
};

Series _$SeriesFromJson(Map<String, dynamic> json) => Series(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  pattern: (json['pattern'] as num?)?.toInt(),
  resalePutStartTime: json['resale_put_start_time'] as String?,
  resalePutEndTime: json['resale_put_end_time'] as String?,
  resaleBuyStartTime: json['resale_buy_start_time'] as String?,
  resaleBuyEndTime: json['resale_buy_end_time'] as String?,
  resaleStatus: (json['resale_status'] as num?)?.toInt(),
);

Map<String, dynamic> _$SeriesToJson(Series instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'pattern': instance.pattern,
  'resale_put_start_time': instance.resalePutStartTime,
  'resale_put_end_time': instance.resalePutEndTime,
  'resale_buy_start_time': instance.resaleBuyStartTime,
  'resale_buy_end_time': instance.resaleBuyEndTime,
  'resale_status': instance.resaleStatus,
};

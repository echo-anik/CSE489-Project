// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PriceModel _$PriceModelFromJson(Map<String, dynamic> json) => PriceModel(
  id: json['id'] as String,
  componentId: json['component_id'] as String,
  retailerName: json['retailer_name'] as String,
  price: (json['price'] as num).toDouble(),
  url: json['url'] as String?,
  currency: json['currency'] as String? ?? 'USD',
  scrapedAt: DateTime.parse(json['scraped_at'] as String),
  isAvailable: json['is_available'] as bool? ?? true,
);

Map<String, dynamic> _$PriceModelToJson(PriceModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'component_id': instance.componentId,
      'retailer_name': instance.retailerName,
      'price': instance.price,
      'url': instance.url,
      'currency': instance.currency,
      'scraped_at': instance.scrapedAt.toIso8601String(),
      'is_available': instance.isAvailable,
    };

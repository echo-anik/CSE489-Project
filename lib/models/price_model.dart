import 'package:json_annotation/json_annotation.dart';

part 'price_model.g.dart';

@JsonSerializable()
class PriceModel {
  final String id;
  
  @JsonKey(name: 'component_id')
  final String componentId;
  
  @JsonKey(name: 'retailer_name')
  final String retailerName;
  
  final double price;
  
  final String? url;
  
  final String currency;
  
  @JsonKey(name: 'scraped_at')
  final DateTime scrapedAt;
  
  @JsonKey(name: 'is_available')
  final bool isAvailable;

  PriceModel({
    required this.id,
    required this.componentId,
    required this.retailerName,
    required this.price,
    this.url,
    this.currency = 'USD',
    required this.scrapedAt,
    this.isAvailable = true,
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) =>
      _$PriceModelFromJson(json);

  Map<String, dynamic> toJson() => _$PriceModelToJson(this);

  PriceModel copyWith({
    String? id,
    String? componentId,
    String? retailerName,
    double? price,
    String? url,
    String? currency,
    DateTime? scrapedAt,
    bool? isAvailable,
  }) {
    return PriceModel(
      id: id ?? this.id,
      componentId: componentId ?? this.componentId,
      retailerName: retailerName ?? this.retailerName,
      price: price ?? this.price,
      url: url ?? this.url,
      currency: currency ?? this.currency,
      scrapedAt: scrapedAt ?? this.scrapedAt,
      isAvailable: isAvailable ?? this.isAvailable,
    );
  }

  bool get isRecent {
    final now = DateTime.now();
    final diff = now.difference(scrapedAt);
    return diff.inHours < 24; // Consider prices recent if less than 24 hours old
  }

  String get formattedPrice {
    return '\$$price';
  }
}

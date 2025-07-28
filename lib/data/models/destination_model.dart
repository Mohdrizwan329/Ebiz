import '../../domain/entities/destination.dart';

class DestinationModel extends Destination {
  DestinationModel({
    required super.title,
    required super.location,
    required super.imageUrl,
    required super.isOnSale,
  });

  factory DestinationModel.fromJson(Map<String, dynamic> json) {
    return DestinationModel(
      title: json['title'],
      location: json['location'],
      imageUrl: json['imageUrl'],
      isOnSale: json['isOnSale'],
    );
  }
}

import 'package:ebiz/domain/entities/destination.dart';

abstract class DestinationRepository {
  Future<List<Destination>> getDestinations();
}

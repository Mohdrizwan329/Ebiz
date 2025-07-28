import 'package:ebiz/data/repositories/destination_repository.dart';

import '../entities/destination.dart';

class GetDestinations {
  final DestinationRepository repository;

  GetDestinations(this.repository);

  Future<List<Destination>> call() async {
    return await repository.getDestinations();
  }
}

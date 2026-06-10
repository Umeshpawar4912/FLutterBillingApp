import '../../entities/party.dart';
import '../party_repository.dart';

class FetchGstDetailsUseCase {
  final PartyRepository repository;

  FetchGstDetailsUseCase(this.repository);

  Future<Party> execute(String gstNumber) async {
    return await repository.fetchGstDetails(gstNumber);
  }
}

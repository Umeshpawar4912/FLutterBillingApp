import '../../entities/party.dart';
import '../party_repository.dart';

class CreatePartyUseCase {
  final PartyRepository repository;

  CreatePartyUseCase(this.repository);

  Future<void> execute(Party party) async {
    await repository.createParty(party);
  }
}

import '../entities/party.dart';

abstract class PartyRepository {
  Future<List<Party>> getParties();
  Future<Party?> getPartyById(String partyId);
  Future<Party> createParty(Party party);
  Future<Party> updateParty(Party party);
  Future<void> deleteParty(String partyId);
  Future<List<Party>> getPartiesByType(PartyType type);
  Future<List<Party>> searchParties(String query);
  Future<Party> fetchGstDetails(String gstNumber);
}

import '../entities/business.dart';

abstract class BusinessRepository {
  Future<Business?> getBusiness();
  Future<Business> createBusiness(Business business);
  Future<Business> updateBusiness(Business business);
  Future<void> deleteBusiness(String businessId);
}

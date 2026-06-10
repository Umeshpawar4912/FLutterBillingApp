import 'package:dio/dio.dart';
import '../../../domain/entities/party.dart';
import '../../../domain/entities/address.dart';
import '../../models/party_model.dart';

class GstApiDatasource {
  final Dio _dio;
  final String apiKey;

  GstApiDatasource({
    required Dio dio,
    this.apiKey = '',
  }) : _dio = dio;

  Future<Party> fetchGstDetails(String gstin) async {
    try {
      final response = await _dio.get(
        'https://api.example.com/gst/search',
        queryParameters: {'gstin': gstin},
        options: Options(
          headers: {'Authorization': 'Bearer $apiKey'},
        ),
      );

      final data = response.data;

      return Party(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: data['trade_name'] ?? data['legal_name'] ?? '',
        contactNumber: '',
        type: PartyType.customer,
        gstNumber: gstin,
        panNumber: data['pan'] ?? '',
        billingAddress: data['address'] != null
            ? Address(
                street: data['address']['street'] ?? '',
                city: data['address']['city'] ?? '',
                state: data['address']['state'] ?? '',
                pincode: data['address']['pincode'] ?? '',
              )
            : null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );
    } catch (e) {
      throw Exception('Failed to fetch GST details: ${e.toString()}');
    }
  }
}

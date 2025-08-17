import 'package:hospital_app/core/service/http_service.dart';
import 'package:hospital_app/features/probe/model/probe_response.dart';

class ProbeRepository {
  final String _probeEndpoint = '/probes';

  Future<List<ProbeResponse>> getAllProbes() async {
    final HttpService httpService = HttpService();

    final result = httpService.getList<ProbeResponse>(
      endpoint: _probeEndpoint,
      fromJson: ProbeResponse.fromJson,
    );

    return result;
  }
}

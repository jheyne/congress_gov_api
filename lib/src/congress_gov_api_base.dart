import 'package:dio/dio.dart';
import 'models.dart';

const String _defaultRootUrl = 'https://api.congress.gov';
const String _defaultApiVersion = 'v3';

String? congressGovApiKey;

enum CongressGovResponseFormat {
  json,
  xml,
}

class CongressGovApiClient {
  CongressGovApiClient({
    String? apiKey,
    String rootUrl = _defaultRootUrl,
    String apiVersion = _defaultApiVersion,
    CongressGovResponseFormat responseFormat = CongressGovResponseFormat.json,
    Dio? dio,
  }) : _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: '${rootUrl.replaceAll(RegExp(r'/+$'), '')}/$apiVersion/',
               headers: {'x-api-key': apiKey ?? congressGovApiKey},
               queryParameters: {'format': responseFormat.name},
               responseType: ResponseType.json,
             ),
           ) {
    final configuredApiKey = apiKey ?? congressGovApiKey;
    if (configuredApiKey == null || configuredApiKey.trim().isEmpty) {
      throw ArgumentError(
        'An API key is required. Set congressGovApiKey or pass apiKey to CongressGovApiClient.',
      );
    }

    _dio.options.headers['x-api-key'] = configuredApiKey;
    _dio.options.queryParameters['format'] = responseFormat.name;
    _dio.options.responseType =
        responseFormat == CongressGovResponseFormat.json
            ? ResponseType.json
            : ResponseType.plain;
  }

  final Dio _dio;

  Future<Response<dynamic>> getRaw(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) {
    return _dio.get<dynamic>(
      _normalizeEndpoint(endpoint),
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );
  }

  Future<dynamic> get(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final response = await getRaw(
      endpoint,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );

    return response.data;
  }

  Future<Map<String, dynamic>> getJson(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    final data = await get(
      endpoint,
      queryParameters: queryParameters,
      options: options,
      cancelToken: cancelToken,
    );

    if (data is! Map<String, dynamic>) {
      throw FormatException('Expected JSON object response for endpoint $endpoint');
    }

    return data;
  }

  Future<List<Map<String, dynamic>>> getAllPages(
    String endpoint, {
    Map<String, dynamic>? queryParameters,
    int? maxPages,
  }) async {
    final pages = <Map<String, dynamic>>[];
    var currentPage = await getJson(
      endpoint,
      queryParameters: queryParameters,
    );
    pages.add(currentPage);

    while (true) {
      if (maxPages != null && pages.length >= maxPages) {
        break;
      }

      final nextUrl = _extractNextUrl(currentPage);
      if (nextUrl == null) {
        break;
      }

      final response = await _dio.getUri<dynamic>(Uri.parse(nextUrl));
      final data = response.data;
      if (data is! Map<String, dynamic>) {
        throw const FormatException('Expected JSON object response for paged request');
      }

      currentPage = data;
      pages.add(currentPage);
    }

    return pages;
  }

  Future<Map<String, dynamic>> getAllBills({
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(BillEndpoints.allBills, queryParameters: queryParameters);
  }

  Future<Map<String, dynamic>> getBillsByCongress(
    int congress, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.byCongress(congress),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillsByChamber(
    int congress,
    String chamber, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.byChamber(congress, chamber),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBill(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.details(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillActions(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.actions(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillAmendments(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.amendments(
        congress: congress,
        chamber: chamber,
        number: number,
      ),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillCommittees(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.committees(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillCosponsors(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.cosponsors(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillRelatedBills(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.relatedBills(
        congress: congress,
        chamber: chamber,
        number: number,
      ),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillSubjects(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.subjects(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillSummaries(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.summaries(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillTexts(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.texts(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  Future<Map<String, dynamic>> getBillTitles(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) {
    return getJson(
      BillEndpoints.titles(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
  }

  // Typed response methods

  /// Get all bills with typed response
  Future<BillsResponse> getAllBillsTyped({
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(BillEndpoints.allBills, queryParameters: queryParameters);
    return BillsResponse.fromJson(data);
  }

  /// Get bills by congress with typed response
  Future<BillsResponse> getBillsByCongressTyped(
    int congress, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.byCongress(congress),
      queryParameters: queryParameters,
    );
    return BillsResponse.fromJson(data);
  }

  /// Get bills by chamber with typed response
  Future<BillsResponse> getBillsByChamberTyped(
    int congress,
    String chamber, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.byChamber(congress, chamber),
      queryParameters: queryParameters,
    );
    return BillsResponse.fromJson(data);
  }

  /// Get a specific bill with typed response
  Future<BillResponse> getBillTyped(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.details(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
    return BillResponse.fromJson(data);
  }

  /// Get bill actions with typed response
  Future<BillActionsResponse> getBillActionsTyped(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.actions(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
    return BillActionsResponse.fromJson(data);
  }

  /// Get bill titles with typed response
  Future<BillTitlesResponse> getBillTitlesTyped(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.titles(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
    return BillTitlesResponse.fromJson(data);
  }

  /// Get bill subjects with typed response
  Future<BillSubjectsResponse> getBillSubjectsTyped(
    int congress,
    String chamber,
    String number, {
    Map<String, dynamic>? queryParameters,
  }) async {
    final data = await getJson(
      BillEndpoints.subjects(congress: congress, chamber: chamber, number: number),
      queryParameters: queryParameters,
    );
    return BillSubjectsResponse.fromJson(data);
  }

  String _normalizeEndpoint(String endpoint) => endpoint.replaceFirst(RegExp(r'^/+'), '');

  String? _extractNextUrl(Map<String, dynamic> payload) {
    final pagination = payload['pagination'];
    if (pagination is! Map<String, dynamic>) {
      return null;
    }

    final next = pagination['next'];
    if (next is String && next.isNotEmpty) {
      return next;
    }

    return null;
  }
}

abstract final class BillEndpoints {
  static const String allBills = 'bill';

  static String byCongress(int congress) => '$allBills/$congress';

  static String byChamber(int congress, String chamber) =>
      '${byCongress(congress)}/${_segment(chamber)}';

  static String details({
    required int congress,
    required String chamber,
    required String number,
  }) => '${byChamber(congress, chamber)}/${_segment(number)}';

  static String actions({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/actions';

  static String amendments({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/amendments';

  static String committees({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/committees';

  static String cosponsors({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/cosponsors';

  static String relatedBills({
    required int congress,
    required String chamber,
    required String number,
  }) =>
      '${details(congress: congress, chamber: chamber, number: number)}/relatedbills';

  static String subjects({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/subjects';

  static String summaries({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/summaries';

  static String texts({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/text';

  static String titles({
    required int congress,
    required String chamber,
    required String number,
  }) => '${details(congress: congress, chamber: chamber, number: number)}/titles';

  static String _segment(String value) => value.trim().toLowerCase();
}

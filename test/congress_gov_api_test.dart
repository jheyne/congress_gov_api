import 'package:congress_gov_api/congress_gov_api.dart';
import 'package:test/test.dart';

void main() {
  group('BillEndpoints', () {
    test('builds bill details endpoint', () {
      final endpoint = BillEndpoints.details(
        congress: 117,
        chamber: 'HR',
        number: '21',
      );

      expect(endpoint, equals('bill/117/hr/21'));
    });

    test('builds bill titles endpoint', () {
      final endpoint = BillEndpoints.titles(
        congress: 117,
        chamber: 'hr',
        number: '21',
      );

      expect(endpoint, equals('bill/117/hr/21/titles'));
    });
  });

  group('CongressGovApiClient', () {
    tearDown(() {
      congressGovApiKey = null;
    });

    test('throws when API key is not configured', () {
      expect(() => CongressGovApiClient(), throwsArgumentError);
    });

    test('can be created when global API key is configured', () {
      congressGovApiKey = 'demo-key';

      expect(CongressGovApiClient.new, returnsNormally);
    });
  });

  group('Response Models', () {
    test('BillsResponse.fromJson parses correctly', () {
      final json = {
        'bills': <Map<String, dynamic>>[
          {
            'congress': 117,
            'number': '21',
            'title': 'Test Bill',
            'type': 'hr',
            'originChamber': 'House',
            'originChamberCode': 'H',
            'updateDate': '2021-01-01',
            'updateDateIncludingText': '2021-01-01',
            'url': 'https://api.congress.gov/v3/bill/117/hr/21',
            'latestAction': {
              'actionDate': '2021-01-01',
              'text': 'Introduced in House'
            }
          }
        ],
        'pagination': {
          'count': 1,
          'total': 1
        },
        'request': {
          'billNumber': '21',
          'billType': 'hr',
          'billUrl': 'https://api.congress.gov/v3/bill/117/hr/21',
          'congress': '117',
          'contentType': 'application/json',
          'format': 'json'
        }
      };

      final response = BillsResponse.fromJson(json);

      expect(response.bills, hasLength(1));
      expect(response.bills.first.number, equals('21'));
      expect(response.bills.first.congress, equals(117));
      expect(response.pagination.count, equals(1));
    });

    test('BillTitlesResponse.fromJson parses correctly', () {
      final json = {
        'titles': <Map<String, dynamic>>[
          {
            'title': 'Test Title',
            'titleType': 'Official Title as Introduced',
            'titleTypeCode': 'O',
            'chamberCode': 'H',
            'chamberName': 'House',
            'billTextVersionCode': 'IH',
            'billTextVersionName': 'Introduced in House'
          }
        ],
        'pagination': {
          'count': 1,
          'total': 1
        },
        'request': {
          'billNumber': '21',
          'billType': 'hr',
          'billUrl': 'https://api.congress.gov/v3/bill/117/hr/21',
          'congress': '117',
          'contentType': 'application/json',
          'format': 'json'
        }
      };

      final response = BillTitlesResponse.fromJson(json);

      expect(response.titles, hasLength(1));
      expect(response.titles.first.title, equals('Test Title'));
      expect(response.titles.first.titleType, equals('Official Title as Introduced'));
    });
  });
}

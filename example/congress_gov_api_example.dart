import 'package:congress_gov_api/congress_gov_api.dart';

Future<void> main() async {
  congressGovApiKey = const String.fromEnvironment('CONGRESS_GOV_API_KEY');

  final client = CongressGovApiClient();
  
  // Using typed response methods
  final titlesResponse = await client.getBillTitlesTyped(117, 'hr', '21', queryParameters: {'limit': 1});
  
  print('Bill: ${titlesResponse.request.congress}/${titlesResponse.request.billType}/${titlesResponse.request.billNumber}');
  print('Total titles: ${titlesResponse.pagination.total}');
  
  if (titlesResponse.titles.isNotEmpty) {
    print('First title: ${titlesResponse.titles.first.title}');
  }
}

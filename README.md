# congress_gov_api

A Dart client for the Congress.gov API, modeled after the official sample clients and implemented with [`dio`](https://pub.dev/packages/dio).

## Requirements

- A Congress.gov API key: https://api.congress.gov/sign-up/

## API key configuration

An API key is required for every request.

Set the package-level variable from your consuming app:

```dart
import 'package:congress_gov_api/congress_gov_api.dart';

void configureApi() {
	congressGovApiKey = const String.fromEnvironment('CONGRESS_GOV_API_KEY');
}
```

Or pass it directly when creating a client:

```dart
final client = CongressGovApiClient(apiKey: 'your-api-key');
```

## Usage

```dart
import 'package:congress_gov_api/congress_gov_api.dart';

Future<void> main() async {
	congressGovApiKey = const String.fromEnvironment('CONGRESS_GOV_API_KEY');

	final client = CongressGovApiClient();

  // Dynamic responses (Map<String, dynamic>)
  final bill = await client.getBill(117, 'hr', '21');
  final titles = await client.getBillTitles(117, 'hr', '21', queryParameters: {'limit': 1});

  print(bill['request']);
  print(titles['titles']);

  // Typed responses (strongly typed models)
  final billTyped = await client.getBillTyped(117, 'hr', '21');
  final titlesTyped = await client.getBillTitlesTyped(117, 'hr', '21', queryParameters: {'limit': 1});

  print('Bill title: ${billTyped.bill.title}');
  print('First title: ${titlesTyped.titles.first.title}');
}
```

## Response models

The client provides both dynamic (`Map<String, dynamic>`) and typed response methods:

- Dynamic methods: Return raw JSON as maps for maximum flexibility
- Typed methods: Return strongly typed models with IntelliSense support

Available typed response models:
- `BillsResponse` - for bill lists
- `BillResponse` - for individual bills  
- `BillTitlesResponse` - for bill titles
- `BillActionsResponse` - for bill actions
- `BillSubjectsResponse` - for bill subjects

All models include proper JSON serialization and null-safety.

## Included bill endpoint helpers

**Dynamic methods (return `Map<String, dynamic>`):**
- `getAllBills`
- `getBillsByCongress`
- `getBillsByChamber`
- `getBill`
- `getBillActions`
- `getBillAmendments`
- `getBillCommittees`
- `getBillCosponsors`
- `getBillRelatedBills`
- `getBillSubjects`
- `getBillSummaries`
- `getBillTexts`
- `getBillTitles`

**Typed methods (return strongly typed models):**
- `getAllBillsTyped` → `BillsResponse`
- `getBillsByCongressTyped` → `BillsResponse`  
- `getBillsByChamberTyped` → `BillsResponse`
- `getBillTyped` → `BillResponse`
- `getBillActionsTyped` → `BillActionsResponse`
- `getBillTitlesTyped` → `BillTitlesResponse`
- `getBillSubjectsTyped` → `BillSubjectsResponse`

## Pagination helper

Use `getAllPages` to follow API `pagination.next` links until the final page:

```dart
final pages = await client.getAllPages(
	BillEndpoints.byCongress(117),
	queryParameters: {'limit': 20},
);

print('Fetched pages: ${pages.length}');
```

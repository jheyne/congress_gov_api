// Response models for the Congress.gov API

class ApiRequest {
  ApiRequest({
    required this.billNumber,
    required this.billType,
    required this.billUrl,
    required this.congress,
    required this.contentType,
    required this.format,
  });

  factory ApiRequest.fromJson(Map<String, dynamic> json) {
    return ApiRequest(
      billNumber: json['billNumber'] as String? ?? '',
      billType: json['billType'] as String? ?? '',
      billUrl: json['billUrl'] as String? ?? '',
      congress: json['congress'] as String? ?? '',
      contentType: json['contentType'] as String? ?? '',
      format: json['format'] as String? ?? '',
    );
  }

  final String billNumber;
  final String billType;
  final String billUrl;
  final String congress;
  final String contentType;
  final String format;

  Map<String, dynamic> toJson() {
    return {
      'billNumber': billNumber,
      'billType': billType,
      'billUrl': billUrl,
      'congress': congress,
      'contentType': contentType,
      'format': format,
    };
  }
}

class Pagination {
  Pagination({
    required this.count,
    required this.total,
    this.next,
    this.prev,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      count: json['count'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
      next: json['next'] as String?,
      prev: json['prev'] as String?,
    );
  }

  final int count;
  final int total;
  final String? next;
  final String? prev;

  Map<String, dynamic> toJson() {
    return {
      'count': count,
      'total': total,
      if (next != null) 'next': next,
      if (prev != null) 'prev': prev,
    };
  }
}

class Bill {
  Bill({
    required this.congress,
    required this.latestAction,
    required this.number,
    required this.originChamber,
    required this.originChamberCode,
    required this.title,
    required this.type,
    required this.updateDate,
    required this.updateDateIncludingText,
    required this.url,
  });

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      congress: json['congress'] as int? ?? 0,
      latestAction: json['latestAction'] != null
          ? LatestAction.fromJson(json['latestAction'] as Map<String, dynamic>)
          : LatestAction.empty(),
      number: json['number'] as String? ?? '',
      originChamber: json['originChamber'] as String? ?? '',
      originChamberCode: json['originChamberCode'] as String? ?? '',
      title: json['title'] as String? ?? '',
      type: json['type'] as String? ?? '',
      updateDate: json['updateDate'] as String? ?? '',
      updateDateIncludingText: json['updateDateIncludingText'] as String? ?? '',
      url: json['url'] as String? ?? '',
    );
  }

  final int congress;
  final LatestAction latestAction;
  final String number;
  final String originChamber;
  final String originChamberCode;
  final String title;
  final String type;
  final String updateDate;
  final String updateDateIncludingText;
  final String url;

  Map<String, dynamic> toJson() {
    return {
      'congress': congress,
      'latestAction': latestAction.toJson(),
      'number': number,
      'originChamber': originChamber,
      'originChamberCode': originChamberCode,
      'title': title,
      'type': type,
      'updateDate': updateDate,
      'updateDateIncludingText': updateDateIncludingText,
      'url': url,
    };
  }
}

class LatestAction {
  LatestAction({
    required this.actionDate,
    required this.text,
  });

  factory LatestAction.fromJson(Map<String, dynamic> json) {
    return LatestAction(
      actionDate: json['actionDate'] as String? ?? '',
      text: json['text'] as String? ?? '',
    );
  }

  factory LatestAction.empty() {
    return LatestAction(actionDate: '', text: '');
  }

  final String actionDate;
  final String text;

  Map<String, dynamic> toJson() {
    return {
      'actionDate': actionDate,
      'text': text,
    };
  }
}

class BillsResponse {
  BillsResponse({
    required this.bills,
    required this.pagination,
    required this.request,
  });

  factory BillsResponse.fromJson(Map<String, dynamic> json) {
    final billsList = json['bills'] as List<dynamic>? ?? [];
    return BillsResponse(
      bills: billsList
          .cast<Map<String, dynamic>>()
          .map(Bill.fromJson)
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : Pagination(count: 0, total: 0),
      request: json['request'] != null
          ? ApiRequest.fromJson(json['request'] as Map<String, dynamic>)
          : ApiRequest(
              billNumber: '',
              billType: '',
              billUrl: '',
              congress: '',
              contentType: '',
              format: '',
            ),
    );
  }

  final List<Bill> bills;
  final Pagination pagination;
  final ApiRequest request;

  Map<String, dynamic> toJson() {
    return {
      'bills': bills.map((b) => b.toJson()).toList(),
      'pagination': pagination.toJson(),
      'request': request.toJson(),
    };
  }
}

class BillResponse {
  BillResponse({
    required this.bill,
    required this.request,
  });

  factory BillResponse.fromJson(Map<String, dynamic> json) {
    return BillResponse(
      bill: json['bill'] != null
          ? Bill.fromJson(json['bill'] as Map<String, dynamic>)
          : Bill.fromJson({}),
      request: json['request'] != null
          ? ApiRequest.fromJson(json['request'] as Map<String, dynamic>)
          : ApiRequest(
              billNumber: '',
              billType: '',
              billUrl: '',
              congress: '',
              contentType: '',
              format: '',
            ),
    );
  }

  final Bill bill;
  final ApiRequest request;

  Map<String, dynamic> toJson() {
    return {
      'bill': bill.toJson(),
      'request': request.toJson(),
    };
  }
}

class BillTitle {
  BillTitle({
    required this.billTextVersionCode,
    required this.billTextVersionName,
    required this.chamberCode,
    required this.chamberName,
    required this.title,
    required this.titleType,
    required this.titleTypeCode,
  });

  factory BillTitle.fromJson(Map<String, dynamic> json) {
    return BillTitle(
      billTextVersionCode: json['billTextVersionCode'] as String? ?? '',
      billTextVersionName: json['billTextVersionName'] as String? ?? '',
      chamberCode: json['chamberCode'] as String? ?? '',
      chamberName: json['chamberName'] as String? ?? '',
      title: json['title'] as String? ?? '',
      titleType: json['titleType'] as String? ?? '',
      titleTypeCode: json['titleTypeCode'] as String? ?? '',
    );
  }

  final String billTextVersionCode;
  final String billTextVersionName;
  final String chamberCode;
  final String chamberName;
  final String title;
  final String titleType;
  final String titleTypeCode;

  Map<String, dynamic> toJson() {
    return {
      'billTextVersionCode': billTextVersionCode,
      'billTextVersionName': billTextVersionName,
      'chamberCode': chamberCode,
      'chamberName': chamberName,
      'title': title,
      'titleType': titleType,
      'titleTypeCode': titleTypeCode,
    };
  }
}

class BillTitlesResponse {
  BillTitlesResponse({
    required this.titles,
    required this.pagination,
    required this.request,
  });

  factory BillTitlesResponse.fromJson(Map<String, dynamic> json) {
    final titlesList = json['titles'] as List<dynamic>? ?? [];
    return BillTitlesResponse(
      titles: titlesList
          .cast<Map<String, dynamic>>()
          .map(BillTitle.fromJson)
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : Pagination(count: 0, total: 0),
      request: json['request'] != null
          ? ApiRequest.fromJson(json['request'] as Map<String, dynamic>)
          : ApiRequest(
              billNumber: '',
              billType: '',
              billUrl: '',
              congress: '',
              contentType: '',
              format: '',
            ),
    );
  }

  final List<BillTitle> titles;
  final Pagination pagination;
  final ApiRequest request;

  Map<String, dynamic> toJson() {
    return {
      'titles': titles.map((t) => t.toJson()).toList(),
      'pagination': pagination.toJson(),
      'request': request.toJson(),
    };
  }
}

class BillAction {
  BillAction({
    required this.actionCode,
    required this.actionDate,
    required this.actionTime,
    required this.sourceSystem,
    required this.text,
    required this.type,
  });

  factory BillAction.fromJson(Map<String, dynamic> json) {
    return BillAction(
      actionCode: json['actionCode'] as String? ?? '',
      actionDate: json['actionDate'] as String? ?? '',
      actionTime: json['actionTime'] as String? ?? '',
      sourceSystem: json['sourceSystem'] != null
          ? SourceSystem.fromJson(json['sourceSystem'] as Map<String, dynamic>)
          : SourceSystem.empty(),
      text: json['text'] as String? ?? '',
      type: json['type'] as String? ?? '',
    );
  }

  final String actionCode;
  final String actionDate;
  final String actionTime;
  final SourceSystem sourceSystem;
  final String text;
  final String type;

  Map<String, dynamic> toJson() {
    return {
      'actionCode': actionCode,
      'actionDate': actionDate,
      'actionTime': actionTime,
      'sourceSystem': sourceSystem.toJson(),
      'text': text,
      'type': type,
    };
  }
}

class SourceSystem {
  SourceSystem({
    required this.code,
    required this.name,
  });

  factory SourceSystem.fromJson(Map<String, dynamic> json) {
    return SourceSystem(
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
    );
  }

  factory SourceSystem.empty() {
    return SourceSystem(code: '', name: '');
  }

  final String code;
  final String name;

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'name': name,
    };
  }
}

class BillActionsResponse {
  BillActionsResponse({
    required this.actions,
    required this.pagination,
    required this.request,
  });

  factory BillActionsResponse.fromJson(Map<String, dynamic> json) {
    final actionsList = json['actions'] as List<dynamic>? ?? [];
    return BillActionsResponse(
      actions: actionsList
          .cast<Map<String, dynamic>>()
          .map(BillAction.fromJson)
          .toList(),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : Pagination(count: 0, total: 0),
      request: json['request'] != null
          ? ApiRequest.fromJson(json['request'] as Map<String, dynamic>)
          : ApiRequest(
              billNumber: '',
              billType: '',
              billUrl: '',
              congress: '',
              contentType: '',
              format: '',
            ),
    );
  }

  final List<BillAction> actions;
  final Pagination pagination;
  final ApiRequest request;

  Map<String, dynamic> toJson() {
    return {
      'actions': actions.map((a) => a.toJson()).toList(),
      'pagination': pagination.toJson(),
      'request': request.toJson(),
    };
  }
}

class BillSubject {
  BillSubject({
    required this.name,
  });

  factory BillSubject.fromJson(Map<String, dynamic> json) {
    return BillSubject(
      name: json['name'] as String? ?? '',
    );
  }

  final String name;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
    };
  }
}

class BillSubjectsData {
  BillSubjectsData({
    required this.legislativeSubjects,
    this.policyArea,
  });

  factory BillSubjectsData.fromJson(Map<String, dynamic> json) {
    final subjects = json['legislativeSubjects'] as List<dynamic>? ?? [];
    return BillSubjectsData(
      legislativeSubjects: subjects
          .cast<Map<String, dynamic>>()
          .map(BillSubject.fromJson)
          .toList(),
      policyArea: json['policyArea'] != null
          ? BillSubject.fromJson(json['policyArea'] as Map<String, dynamic>)
          : null,
    );
  }

  final List<BillSubject> legislativeSubjects;
  final BillSubject? policyArea;

  Map<String, dynamic> toJson() {
    return {
      'legislativeSubjects': legislativeSubjects.map((s) => s.toJson()).toList(),
      if (policyArea != null) 'policyArea': policyArea!.toJson(),
    };
  }
}

class BillSubjectsResponse {
  BillSubjectsResponse({
    required this.subjects,
    required this.pagination,
    required this.request,
  });

  factory BillSubjectsResponse.fromJson(Map<String, dynamic> json) {
    return BillSubjectsResponse(
      subjects: json['subjects'] != null
          ? BillSubjectsData.fromJson(json['subjects'] as Map<String, dynamic>)
          : BillSubjectsData.fromJson({}),
      pagination: json['pagination'] != null
          ? Pagination.fromJson(json['pagination'] as Map<String, dynamic>)
          : Pagination(count: 0, total: 0),
      request: json['request'] != null
          ? ApiRequest.fromJson(json['request'] as Map<String, dynamic>)
          : ApiRequest(
              billNumber: '',
              billType: '',
              billUrl: '',
              congress: '',
              contentType: '',
              format: '',
            ),
    );
  }

  final BillSubjectsData subjects;
  final Pagination pagination;
  final ApiRequest request;

  Map<String, dynamic> toJson() {
    return {
      'subjects': subjects.toJson(),
      'pagination': pagination.toJson(),
      'request': request.toJson(),
    };
  }
}
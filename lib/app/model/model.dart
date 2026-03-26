// class CrmLeads {
//   int? pageNumber;
//   int? pageSize;
//   int? totalCount;
//   int? totalPages;
//   List<Data>? data;

//   CrmLeads({this.pageNumber, this.pageSize, this.totalCount, this.totalPages, this.data});

//   CrmLeads.fromJson(Map<String, dynamic> json) {
//     pageNumber = json['pageNumber'];
//     pageSize = json['pageSize'];
//     totalCount = json['totalCount'];
//     totalPages = json['totalPages'];
//     if (json['data'] != null) {
//       data = <Data>[];
//       json['data'].forEach((v) {
//         data!.add(Data.fromJson(v));
//       });
//     }
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = {};
//     data['pageNumber'] = pageNumber;
//     data['pageSize'] = pageSize;
//     data['totalCount'] = totalCount;
//     data['totalPages'] = totalPages;
//     if (this.data != null) {
//       data['data'] = this.data!.map((v) => v.toJson()).toList();
//     }
//     return data;
//   }
// }

class CrmLeads {
  int? id;
  String? leadgenId;
  String? formId;
  String? formName;
  String? pageId;
  String? pageName;
  String? appId;
  String? appName;
  String? adId;
  String? adSetId;
  String? campaignId;
  String? adName;
  String? adSetName;
  String? campaignName;
  String? createdTime;
  String? fullName;
  String? email;
  String? phone;
  String? city;
  String? state;
  String? country;
  String? zipCode;
  List<Fields>? fields;

  CrmLeads({
    this.id,
    this.leadgenId,
    this.formId,
    this.formName,
    this.pageId,
    this.pageName,
    this.appId,
    this.appName,
    this.adId,
    this.adSetId,
    this.campaignId,
    this.adName,
    this.adSetName,
    this.campaignName,
    this.createdTime,
    this.fullName,
    this.email,
    this.phone,
    this.city,
    this.state,
    this.country,
    this.zipCode,
    this.fields,
  });

  CrmLeads.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leadgenId = json['leadgenId'];
    formId = json['formId'];
    formName = json['formName'];
    pageId = json['pageId'];
    pageName = json['pageName'];
    appId = json['appId'];
    appName = json['appName'];
    adId = json['adId'];
    adSetId = json['adSetId'];
    campaignId = json['campaignId'];
    adName = json['adName'];
    adSetName = json['adSetName'];
    campaignName = json['campaignName'];
    createdTime = json['createdTime'];
    fullName = json['fullName'];
    email = json['email'];
    phone = json['phone'];
    city = json['city'];
    state = json['state'];
    country = json['country'];
    zipCode = json['zipCode'];
    if (json['fields'] != null) {
      fields = <Fields>[];
      json['fields'].forEach((v) {
        fields!.add(Fields.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['leadgenId'] = leadgenId;
    data['formId'] = formId;
    data['formName'] = formName;
    data['pageId'] = pageId;
    data['pageName'] = pageName;
    data['appId'] = appId;
    data['appName'] = appName;
    data['adId'] = adId;
    data['adSetId'] = adSetId;
    data['campaignId'] = campaignId;
    data['adName'] = adName;
    data['adSetName'] = adSetName;
    data['campaignName'] = campaignName;
    data['createdTime'] = createdTime;
    data['fullName'] = fullName;
    data['email'] = email;
    data['phone'] = phone;
    data['city'] = city;
    data['state'] = state;
    data['country'] = country;
    data['zipCode'] = zipCode;
    if (fields != null) {
      data['fields'] = fields!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Fields {
  String? key;
  String? value;

  Fields({this.key, this.value});

  Fields.fromJson(Map<String, dynamic> json) {
    key = json['key'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['key'] = key;
    data['value'] = value;
    return data;
  }
}



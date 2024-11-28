class GetcontractsListModel {
  String? status;
  String? message;
  List<Data>? data;

  GetcontractsListModel({this.status, this.message, this.data});

  GetcontractsListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? id;
  String? supplierId;
  String? venueId;
  String? bridegroomId;
  String? categoryId;
  String? uploadedBy;
  String? contactTitle;
  String? contractFile;
  String? contractDate;
  String? contractDesc;
  String? contractAmount;
  String? createdAt;
  String? supplierName;
  String? supplierEmail;
  String? venueName;
  String? venueEmail;

  Data(
      {this.id,
        this.supplierId,
        this.venueId,
        this.bridegroomId,
        this.categoryId,
        this.uploadedBy,
        this.contactTitle,
        this.contractFile,
        this.contractDate,
        this.contractDesc,
        this.contractAmount,
        this.createdAt,
        this.supplierName,
        this.supplierEmail,
        this.venueName,
        this.venueEmail});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    supplierId = json['supplier_id'];
    venueId = json['venue_id'];
    bridegroomId = json['bridegroom_id'];
    categoryId = json['category_id'];
    uploadedBy = json['uploaded_by'];
    contactTitle = json['contact_title'];
    contractFile = json['contract_file'];
    contractDate = json['contract_date'];
    contractDesc = json['contract_desc'];
    contractAmount = json['contract_amount'];
    createdAt = json['created_at'];
    supplierName = json['supplier_name'];
    supplierEmail = json['supplier_email'];
    venueName = json['venue_name'];
    venueEmail = json['venue_email'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['supplier_id'] = this.supplierId;
    data['venue_id'] = this.venueId;
    data['bridegroom_id'] = this.bridegroomId;
    data['category_id'] = this.categoryId;
    data['uploaded_by'] = this.uploadedBy;
    data['contact_title'] = this.contactTitle;
    data['contract_file'] = this.contractFile;
    data['contract_date'] = this.contractDate;
    data['contract_desc'] = this.contractDesc;
    data['contract_amount'] = this.contractAmount;
    data['created_at'] = this.createdAt;
    data['supplier_name'] = this.supplierName;
    data['supplier_email'] = this.supplierEmail;
    data['venue_name'] = this.venueName;
    data['venue_email'] = this.venueEmail;
    return data;
  }
}

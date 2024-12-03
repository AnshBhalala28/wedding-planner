class DeleateGuestsModel1 {
  String? status;
  String? message;

  DeleateGuestsModel1({this.status, this.message});

  DeleateGuestsModel1.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    return data;
  }
}

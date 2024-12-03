class ViewAccommodationModel {
  String? status;
  String? message;
  List<Accommodation>? accommodation;

  ViewAccommodationModel({this.status, this.message, this.accommodation});

  ViewAccommodationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['accommodation'] != null) {
      accommodation = <Accommodation>[];
      json['accommodation'].forEach((v) {
        accommodation!.add(new Accommodation.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.accommodation != null) {
      data['accommodation'] =
          this.accommodation!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Accommodation {
  String? id;
  String? uid;
  String? numberOfRooms;
  List<Guest>? guest;
  String? note;
  String? link;
  String? bookedBy;
  String? createdAt;
  String? updatedAt;

  Accommodation(
      {this.id,
        this.uid,
        this.numberOfRooms,
        this.guest,
        this.note,
        this.link,
        this.bookedBy,
        this.createdAt,
        this.updatedAt});

  Accommodation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    uid = json['uid'];
    numberOfRooms = json['number_of_rooms'];
    if (json['guest'] != null) {
      guest = <Guest>[];
      json['guest'].forEach((v) {
        guest!.add(new Guest.fromJson(v));
      });
    }
    note = json['note'];
    link = json['link'];
    bookedBy = json['booked_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['uid'] = this.uid;
    data['number_of_rooms'] = this.numberOfRooms;
    if (this.guest != null) {
      data['guest'] = this.guest!.map((v) => v.toJson()).toList();
    }
    data['note'] = this.note;
    data['link'] = this.link;
    data['booked_by'] = this.bookedBy;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    return data;
  }
}

class Guest {
  String? name;

  Guest({this.name});

  Guest.fromJson(Map<String, dynamic> json) {
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    return data;
  }
}

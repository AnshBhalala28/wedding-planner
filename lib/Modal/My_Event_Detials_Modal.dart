class My_Event_Details_Modal {
  String? status;
  String? message;
  EventDetails? eventDetails;

  My_Event_Details_Modal({this.status, this.message, this.eventDetails});

  My_Event_Details_Modal.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    eventDetails = json['eventDetails'] != null
        ? new EventDetails.fromJson(json['eventDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.eventDetails != null) {
      data['eventDetails'] = this.eventDetails!.toJson();
    }
    return data;
  }
}

class EventDetails {
  String? eventId;
  String? vid;
  String? eventType;
  String? bookingType;
  String? eventName;
  String? eventComments;
  String? guests;
  String? datesOfEvent;
  String? billingAddress;
  String? postCode;
  List<TeamMembers>? teamMembers;
  String? eventGroupId;
  List<EventSpaceIds>? eventSpaceIds;
  List<EventSpaceTiming>? eventSpaceTiming;
  String? coupleEmail;
  String? etcSpaces;
  String? otherInfoDesc;
  String? otherInfoFiles;
  String? createdAt;
  String? id;
  String? brideName;
  String? groomName;
  String? functionDate;
  String? profileImg;
  String? email;
  String? password;
  String? phone;
  String? address;
  String? forgotPassKey;
  String? budget;
  String? finalCost;
  List<String>? eventCompanies;
  List<EventContacts>? eventContacts;
  List<EventCouples>? eventCouples;

  EventDetails(
      {this.eventId,
        this.vid,
        this.eventType,
        this.bookingType,
        this.eventName,
        this.eventComments,
        this.guests,
        this.datesOfEvent,
        this.billingAddress,
        this.postCode,
        this.teamMembers,
        this.eventGroupId,
        this.eventSpaceIds,
        this.eventSpaceTiming,
        this.coupleEmail,
        this.etcSpaces,
        this.otherInfoDesc,
        this.otherInfoFiles,
        this.createdAt,
        this.id,
        this.brideName,
        this.groomName,
        this.functionDate,
        this.profileImg,
        this.email,
        this.password,
        this.phone,
        this.address,
        this.forgotPassKey,
        this.budget,
        this.finalCost,
        this.eventCompanies,
        this.eventContacts,
        this.eventCouples});

  EventDetails.fromJson(Map<String, dynamic> json) {
    eventId = json['event_id'];
    vid = json['vid'];
    eventType = json['event_type'];
    bookingType = json['booking_type'];
    eventName = json['event_name'];
    eventComments = json['event_comments'];
    guests = json['guests'];
    datesOfEvent = json['dates_of_event'];
    billingAddress = json['billing_address'];
    postCode = json['post_code'];
    if (json['team_members'] != null) {
      teamMembers = <TeamMembers>[];
      json['team_members'].forEach((v) {
        teamMembers!.add(TeamMembers.fromJson(v));
      });
    }
    eventGroupId = json['event_group_id'];
    if (json['event_space_ids'] != null) {
      eventSpaceIds = <EventSpaceIds>[];
      json['event_space_ids'].forEach((v) {
        eventSpaceIds!.add(EventSpaceIds.fromJson(v));
      });
    }
    if (json['event_space_timing'] != null) {
      eventSpaceTiming = <EventSpaceTiming>[];
      json['event_space_timing'].forEach((v) {
        eventSpaceTiming!.add(EventSpaceTiming.fromJson(v));
      });
    }
    coupleEmail = json['couple_email'];
    etcSpaces = json['etc_spaces'];
    otherInfoDesc = json['other_info_desc'];
    otherInfoFiles = json['other_info_files'];
    createdAt = json['created_at'];
    id = json['id'];
    brideName = json['BrideName'];
    groomName = json['GroomName'];
    functionDate = json['FunctionDate'];
    profileImg = json['profile_img'];
    email = json['Email'];
    password = json['Password'];
    phone = json['phone'];
    address = json['address'];
    forgotPassKey = json['forgot_pass_key'];
    budget = json['budget'];
    finalCost = json['final_cost'];
    if (json['eventCompanies'] != null) {
      eventCompanies = <String>[];
      json['eventCompanies'].forEach((v) {
        eventCompanies!.add(v);  // Adding string directly
      });
    }
    if (json['eventContacts'] != null) {
      eventContacts = <EventContacts>[];
      json['eventContacts'].forEach((v) {
        eventContacts!.add(EventContacts.fromJson(v));
      });
    }
    if (json['eventCouples'] != null) {
      eventCouples = <EventCouples>[];
      json['eventCouples'].forEach((v) {
        eventCouples!.add(EventCouples.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['event_id'] = eventId;
    data['vid'] = vid;
    data['event_type'] = eventType;
    data['booking_type'] = bookingType;
    data['event_name'] = eventName;
    data['event_comments'] = eventComments;
    data['guests'] = guests;
    data['dates_of_event'] = datesOfEvent;
    data['billing_address'] = billingAddress;
    data['post_code'] = postCode;
    if (teamMembers != null) {
      data['team_members'] = teamMembers!.map((v) => v.toJson()).toList();
    }
    data['event_group_id'] = eventGroupId;
    if (eventSpaceIds != null) {
      data['event_space_ids'] = eventSpaceIds!.map((v) => v.toJson()).toList();
    }
    if (eventSpaceTiming != null) {
      data['event_space_timing'] = eventSpaceTiming!.map((v) => v.toJson()).toList();
    }
    data['couple_email'] = coupleEmail;
    data['etc_spaces'] = etcSpaces;
    data['other_info_desc'] = otherInfoDesc;
    data['other_info_files'] = otherInfoFiles;
    data['created_at'] = createdAt;
    data['id'] = id;
    data['BrideName'] = brideName;
    data['GroomName'] = groomName;
    data['FunctionDate'] = functionDate;
    data['profile_img'] = profileImg;
    data['Email'] = email;
    data['Password'] = password;
    data['phone'] = phone;
    data['address'] = address;
    data['forgot_pass_key'] = forgotPassKey;
    data['budget'] = budget;
    data['final_cost'] = finalCost;
    if (eventCompanies != null) {
      data['eventCompanies'] = eventCompanies;
    }
    if (eventContacts != null) {
      data['eventContacts'] = eventContacts!.map((v) => v.toJson()).toList();
    }
    if (eventCouples != null) {
      data['eventCouples'] = eventCouples!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}


class TeamMembers {
  String? id;
  String? fullName;
  String? profilePicture;
  String? holiday;

  TeamMembers({this.id, this.fullName, this.profilePicture, this.holiday});

  TeamMembers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fullName = json['full_name'];
    profilePicture = json['profile_picture'];
    holiday = json['holiday'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['full_name'] = this.fullName;
    data['profile_picture'] = this.profilePicture;
    data['holiday'] = this.holiday;
    return data;
  }
}

class EventSpaceIds {
  String? id;
  String? eventSpaceName;
  String? eventSpaceTime;
  List<Capacity>? capacity;
  List<String>? docFile;
  List<String>? docFileLabel;
  List<FixedFurniture>? fixedFurniture;

  EventSpaceIds(
      {this.id,
        this.eventSpaceName,
        this.eventSpaceTime,
        this.capacity,
        this.docFile,
        this.docFileLabel,
        this.fixedFurniture});

  EventSpaceIds.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    eventSpaceName = json['event_space_name'];
    eventSpaceTime = json['event_space_time'];
    if (json['capacity'] != null) {
      capacity = <Capacity>[];
      json['capacity'].forEach((v) {
        capacity!.add(new Capacity.fromJson(v));
      });
    }
    docFile = json['doc_file'].cast<String>();
    docFileLabel = json['doc_file_label'].cast<String>();
    if (json['fixed_furniture'] != null) {
      fixedFurniture = <FixedFurniture>[];
      json['fixed_furniture'].forEach((v) {
        fixedFurniture!.add(new FixedFurniture.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['event_space_name'] = this.eventSpaceName;
    data['event_space_time'] = this.eventSpaceTime;
    if (this.capacity != null) {
      data['capacity'] = this.capacity!.map((v) => v.toJson()).toList();
    }
    data['doc_file'] = this.docFile;
    data['doc_file_label'] = this.docFileLabel;
    if (this.fixedFurniture != null) {
      data['fixed_furniture'] =
          this.fixedFurniture!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Capacity {
  String? capacityName;
  String? capacity;

  Capacity({this.capacityName, this.capacity});

  Capacity.fromJson(Map<String, dynamic> json) {
    capacityName = json['capacityName'];
    capacity = json['capacity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['capacityName'] = this.capacityName;
    data['capacity'] = this.capacity;
    return data;
  }
}

class FixedFurniture {
  String? itemName;
  String? itemDetails;

  FixedFurniture({this.itemName, this.itemDetails});

  FixedFurniture.fromJson(Map<String, dynamic> json) {
    itemName = json['itemName'];
    itemDetails = json['itemDetails'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['itemName'] = this.itemName;
    data['itemDetails'] = this.itemDetails;
    return data;
  }
}

class EventSpaceTiming {
  String? startTime;
  String? endTime;

  EventSpaceTiming({this.startTime, this.endTime});

  EventSpaceTiming.fromJson(Map<String, dynamic> json) {
    startTime = json['start_time'];
    endTime = json['end_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['start_time'] = this.startTime;
    data['end_time'] = this.endTime;
    return data;
  }
}

class EventContacts {
  String? eContactId;
  String? eventID;
  String? contactName;
  String? contactEmail;
  String? contactPhone;
  String? createdAt;

  EventContacts(
      {this.eContactId,
        this.eventID,
        this.contactName,
        this.contactEmail,
        this.contactPhone,
        this.createdAt});

  EventContacts.fromJson(Map<String, dynamic> json) {
    eContactId = json['e_contact_id'];
    eventID = json['event_ID'];
    contactName = json['contact_name'];
    contactEmail = json['contact_email'];
    contactPhone = json['contact_phone'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['e_contact_id'] = this.eContactId;
    data['event_ID'] = this.eventID;
    data['contact_name'] = this.contactName;
    data['contact_email'] = this.contactEmail;
    data['contact_phone'] = this.contactPhone;
    data['created_at'] = this.createdAt;
    return data;
  }
}

class EventCouples {
  String? eCId;
  String? eventID;
  String? couplesName;
  String? gender;
  String? createdAt;

  EventCouples(
      {this.eCId, this.eventID, this.couplesName, this.gender, this.createdAt});

  EventCouples.fromJson(Map<String, dynamic> json) {
    eCId = json['e_c_id'];
    eventID = json['event_ID'];
    couplesName = json['couples_name'];
    gender = json['gender'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['e_c_id'] = this.eCId;
    data['event_ID'] = this.eventID;
    data['couples_name'] = this.couplesName;
    data['gender'] = this.gender;
    data['created_at'] = this.createdAt;
    return data;
  }
}

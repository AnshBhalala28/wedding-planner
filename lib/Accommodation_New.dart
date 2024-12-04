import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:wedding_planner/Accommodation_View.dart';
import 'package:wedding_planner/Provider/taskprovider.dart';
import 'package:wedding_planner/widgets/buildErrorDialog.dart';
import 'package:wedding_planner/widgets/const.dart';
import 'package:wedding_planner/widgets/drawer.dart';
import 'package:wedding_planner/widgets/headerwidget.dart';

import 'Modal/AddGuestModel.dart';
import 'Modal/EditGuestModel.dart';
import 'Modal/ViewAccommodationModel.dart';

class Accommodation1 extends StatefulWidget {
  bool? isEdit;
  String? Acid;

  Accommodation1({super.key, required this.Acid, required this.isEdit});

  @override
  State<Accommodation1> createState() => _Accommodation1State();
}

TextEditingController _link = TextEditingController();
TextEditingController _nuberofroom = TextEditingController();
TextEditingController _gusetname = TextEditingController();
TextEditingController _note = TextEditingController();

final _formKey = GlobalKey<FormState>();

List<Map<String, String>> medicines = [];
bool addbutton = true;
bool Setbutton = true;
bool isLoading = true;
bool textfiled = false;
String? deviceName;
String? deviceOS;
List<TextEditingController> _medicineControllers = [];

class _Accommodation1State extends State<Accommodation1> {
  void _removeMedicineField(int index) {
    print("Removing medicine field at index: $index");
    print("Current medicines: $medicines");
    print("Current controllers: $_medicineControllers");

    if (index < _medicineControllers.length) {
      _medicineControllers[index].dispose(); // Dispose of the controller
    }
    setState(() {
      if (index < medicines.length) {
        medicines.removeAt(index); // Remove from the list
        _medicineControllers.removeAt(index); // Remove the controller
      }
    });
  }

  void _addMedicineField() {
    setState(() {
      medicines.add({}); // Add an empty map to the list
      _medicineControllers.add(TextEditingController()); // Add a new controller
    });
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: () {
        _addMedicineField(); // Add new field
        print("_medicineControllers: $_medicineControllers");
      },
      child: Padding(
        padding: Setbutton
            ? EdgeInsets.only(top: 3.h)
            : EdgeInsets.only(bottom: 0.h),
        child: Container(
          alignment: Alignment.center,
          height: 13.w,
          width: 13.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(900),
            color: buttoncolor,
          ),
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildAddeGusetlist() {
    return Column(
      children: List.generate(medicines.length, (index) {
        return Padding(
          padding: EdgeInsets.only(left: 3.5.h, top: 2.5.h),
          child: Row(
            children: [
              Container(
                width: 70.w,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextFormField(
                      validator: (value) {
                        if (value!.isEmpty) {
                          return "Please Enter Guest name";
                        }
                        return null;
                      },
                      keyboardType: TextInputType.text,
                      controller: _medicineControllers[index],
                      // Bind controller dynamically
                      style: TextStyle(height: 1),
                      decoration: InputDecoration(
                        hintText: 'Enter Guest Name',
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textfieldcolor),
                          borderRadius: BorderRadius.circular(90),
                        ),
                        disabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textfieldcolor),
                          borderRadius: BorderRadius.circular(90),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: textfieldcolor),
                          borderRadius: BorderRadius.circular(90),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: textfieldcolor),
                          borderRadius: BorderRadius.circular(90),
                        ),
                        fillColor: textfieldcolor,
                        filled: true,
                        errorStyle: TextStyle(
                          fontSize: 12.sp,
                          fontFamily: 'sofi',
                          letterSpacing: 0.7,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(width: 2.w),
              GestureDetector(
                onTap: () {
                  _removeMedicineField(
                      index); // Remove the selected guest field
                },
                child: Padding(
                  padding: addbutton
                      ? EdgeInsets.only(top: 0.h)
                      : EdgeInsets.only(bottom: 3.h),
                  child: Container(
                    alignment: Alignment.center,
                    height: 13.w,
                    width: 13.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(900),
                      color: buttoncolor,
                    ),
                    child: Icon(
                      Icons.remove_circle_outline,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  void _clearTextFields() {
    setState(() {
      _link.clear();
      _nuberofroom.clear();
      _gusetname.clear();
      _note.clear();
    });
    for (var controller in _medicineControllers) {
      controller.clear(); // Clear all controllers
    }
    _medicineControllers.clear(); // Clear the controllers list
    medicines.clear(); // Clear the medicines list
  }

  final GlobalKey<ScaffoldState> _scaffoldKeyacc = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      isLoading = true;
      textfiled = false;
    });
    _clearTextFields();
    print('Ac Id : ${widget.Acid}');
    widget.isEdit == true
        ? viewguestsap()
        : setState(() {
            isLoading = false;
          });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: drawer1(),
      backgroundColor: bgcolor,
      key: _scaffoldKeyacc,
      extendBody: true,
      body: Form(
        key: _formKey,
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: buttoncolor,
                ),
              )
            : SingleChildScrollView(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 5.h,
                      ),
                      // app bar
                      header(
                          text: "Accommodation",
                          callback1: () {
                            _scaffoldKeyacc.currentState?.openDrawer();
                          }),
                      Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 4.h,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 3.5.h),
                              child: Row(
                                children: [
                                  Container(
                                    width: 70.w,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Guests :-",
                                          style: TextStyle(
                                              fontSize: 14.sp,
                                              fontFamily: 'get',
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1,
                                              color: buttoncolor),
                                        ),
                                        SizedBox(
                                          height: 0.5.h,
                                        ),
                                        widget.isEdit == true
                                            ? (!textfiled)
                                                ? Container()
                                                : TextFormField(
                                                    validator: (value) {
                                                      if (value!.isEmpty) {
                                                        return "Please Enter Guest name";
                                                      }
                                                      return null;
                                                    },
                                                    keyboardType:
                                                        TextInputType.text,
                                                    controller: _gusetname,
                                                    style: TextStyle(height: 1),
                                                    decoration: InputDecoration(
                                                      hintText:
                                                          'Enter Guest Name',
                                                      enabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                          color: textfieldcolor,
                                                        ),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(90),
                                                      ),
                                                      disabledBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color:
                                                                textfieldcolor),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(90),
                                                      ),
                                                      focusedBorder:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color:
                                                                textfieldcolor),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(90),
                                                      ),
                                                      border:
                                                          OutlineInputBorder(
                                                        borderSide: BorderSide(
                                                            color:
                                                                textfieldcolor),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(90),
                                                      ),
                                                      fillColor: textfieldcolor,
                                                      filled: true,
                                                      errorStyle: TextStyle(
                                                          fontSize: 12.sp,
                                                          fontFamily: 'sofi',
                                                          letterSpacing: 0.7,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                    ),
                                                  )
                                            : TextFormField(
                                                validator: (value) {
                                                  if (value!.isEmpty) {
                                                    return "Please Enter Guest name";
                                                  }
                                                  return null;
                                                },
                                                keyboardType:
                                                    TextInputType.text,
                                                controller: _gusetname,
                                                style: TextStyle(height: 1),
                                                decoration: InputDecoration(
                                                  hintText: 'Enter Guest Name',
                                                  enabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                      color: textfieldcolor,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            90),
                                                  ),
                                                  disabledBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: textfieldcolor),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            90),
                                                  ),
                                                  focusedBorder:
                                                      OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: textfieldcolor),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            90),
                                                  ),
                                                  border: OutlineInputBorder(
                                                    borderSide: BorderSide(
                                                        color: textfieldcolor),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            90),
                                                  ),
                                                  fillColor: textfieldcolor,
                                                  filled: true,
                                                  errorStyle: TextStyle(
                                                      fontSize: 12.sp,
                                                      fontFamily: 'sofi',
                                                      letterSpacing: 0.7,
                                                      fontWeight:
                                                          FontWeight.bold),
                                                ),
                                              ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: 2.w,
                                  ),
                                  widget.isEdit == true && (!textfiled)
                                      ? Container()
                                      : _buildAddButton(),
                                ],
                              ),
                            ),
                            _buildAddeGusetlist(),

                            SizedBox(
                              height: widget.isEdit == true && (!textfiled)
                                  ? 1.7.h
                                  : 0.h,
                            ),
                            widget.isEdit == true && (!textfiled)
                                ? Padding(
                                    padding: EdgeInsets.only(right: 8.w),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.only(left: 13.w),
                                          child: GestureDetector(
                                              onTap: () {
                                                setState(() {
                                                  print("data Add");
                                                  textfiled = true;
                                                  _buildAddButton();
                                                  _buildAddeGusetlist();
                                                });
                                              },
                                              child: Container(
                                                height: 5.h,
                                                width: 35.w,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            25),
                                                    color: buttoncolor),
                                                child: Center(
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Icon(
                                                        Icons.add,
                                                        color: Colors.white,
                                                      ),
                                                      SizedBox(
                                                        width: 1.w,
                                                      ),
                                                      Text(
                                                        "Add More",
                                                        style: TextStyle(
                                                            fontSize: 12.sp,
                                                            fontFamily: 'get',
                                                            fontWeight:
                                                                FontWeight.bold,
                                                            letterSpacing: 1,
                                                            color:
                                                                Colors.white),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              )),
                                        ),
                                      ],
                                    ),
                                  )
                                : Container(),
                            SizedBox(
                              height: widget.isEdit == true && (!textfiled)
                                  ? 1.7.h
                                  : 1.h,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 85.w,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Number of Rooms :-",
                                        style: TextStyle(
                                            fontSize: 14.sp,
                                            fontFamily: 'sofi',
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 1,
                                            color: buttoncolor),
                                      ),
                                      SizedBox(
                                        height: 0.5.h,
                                      ),
                                      TextFormField(
                                        validator: (value) {
                                          if (value!.isEmpty) {
                                            return "Please Enter Your Rooms";
                                          }
                                          return null;
                                        },
                                        onChanged: (value) {
                                          setState(() {
                                            _nuberofroom.text = value;
                                          });
                                        },
                                        keyboardType: TextInputType.phone,
                                        style: TextStyle(height: 1),
                                        controller: _nuberofroom,
                                        decoration: InputDecoration(
                                          hintText: 'Enter Your Rooms',
                                          enabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                              color: textfieldcolor,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(90),
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: textfieldcolor),
                                            borderRadius:
                                                BorderRadius.circular(90),
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: textfieldcolor),
                                            borderRadius:
                                                BorderRadius.circular(90),
                                          ),
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                color: textfieldcolor),
                                            borderRadius:
                                                BorderRadius.circular(90),
                                          ),
                                          fillColor: textfieldcolor,
                                          filled: true,
                                          errorStyle: TextStyle(
                                              fontSize: 12.sp,
                                              fontFamily: 'sofi',
                                              letterSpacing: 0.7,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 1.7.h,
                            ),
                            Container(
                              width: 85.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Note:-",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontFamily: 'sofi',
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                        color: buttoncolor),
                                  ),
                                  SizedBox(
                                    height: 0.5.h,
                                  ),
                                  TextFormField(
                                    maxLines: 5,
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please Enter Your Note";
                                      }
                                      return null;
                                    },
                                    onChanged: (value) {
                                      setState(() {
                                        _note.text = value;
                                      });
                                    },
                                    keyboardType: TextInputType.text,
                                    controller: _note,
                                    style: TextStyle(height: 1),
                                    decoration: InputDecoration(
                                      hintText: 'Enter Your Note',
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: textfieldcolor,
                                        ),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      disabledBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(25),
                                      ),
                                      fillColor: textfieldcolor,
                                      filled: true,
                                      errorStyle: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily: 'sofi',
                                        letterSpacing: 0.7,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 1.7.h,
                            ),
                            // DATE
                            Container(
                              width: 85.w,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Link :-",
                                    style: TextStyle(
                                        fontSize: 14.sp,
                                        fontFamily: 'sofi',
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                        color: buttoncolor),
                                  ),
                                  SizedBox(
                                    height: 0.5.h,
                                  ),
                                  TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please Enter Link";
                                      }
                                      return null;
                                    },
                                    keyboardType: TextInputType.text,
                                    style: TextStyle(height: 1),
                                    controller: _link,
                                    decoration: InputDecoration(
                                      hintText: 'Enter Your Link',
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: textfieldcolor,
                                        ),
                                        borderRadius: BorderRadius.circular(90),
                                      ),
                                      disabledBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(90),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(90),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide:
                                            BorderSide(color: textfieldcolor),
                                        borderRadius: BorderRadius.circular(90),
                                      ),
                                      fillColor: textfieldcolor,
                                      filled: true,
                                      errorStyle: TextStyle(
                                          fontSize: 12.sp,
                                          fontFamily: 'sofi',
                                          letterSpacing: 0.7,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: 3.h,
                            ),
                            widget.isEdit == true
                                ? GestureDetector(
                                    onTap: () async {
                                      setState(() {
                                        Setbutton = false;
                                      });
                                      if (_formKey.currentState!.validate()) {
                                        setState(() {
                                          Setbutton = true;
                                        });
                                        await editGuestFormToMap(widget.Acid);
                                      }
                                    },
                                    child: Container(
                                      width: 80.w,
                                      height: 5.h,
                                      decoration: BoxDecoration(
                                        color: buttoncolor,
                                        borderRadius:
                                            BorderRadius.circular(25.sp),
                                      ),
                                      child: Center(
                                          child: Text(
                                        "Update",
                                        style: TextStyle(
                                            fontSize: 17.sp,
                                            color: Colors.white,
                                            fontFamily: 'sofi'),
                                      )),
                                    ),
                                  )
                                : GestureDetector(
                                    onTap: () async {
                                      setState(() {
                                        Setbutton = false;
                                      });
                                      if (_formKey.currentState!.validate()) {
                                        setState(() {
                                          Setbutton = true;
                                        });
                                        await addGuestFormToMap();
                                      }
                                    },
                                    child: Container(
                                      width: 80.w,
                                      height: 5.h,
                                      decoration: BoxDecoration(
                                        color: buttoncolor,
                                        borderRadius:
                                            BorderRadius.circular(25.sp),
                                      ),
                                      child: Center(
                                          child: Text(
                                        "Add",
                                        style: TextStyle(
                                            fontSize: 17.sp,
                                            color: Colors.white,
                                            fontFamily: 'get'),
                                      )),
                                    ),
                                  ),
                            SizedBox(
                              height: 2.h,
                            ),
                          ]),
                    ]),
              ),
      ),
    );
  }

  viewguestsap() {
    checkInternet().then((internet) async {
      if (internet) {
        taskprovider().AddAGuestviewapi().then((response) async {
          ViewAccommodationModel ViewAccommodationdata =
              ViewAccommodationModel.fromJson(json.decode(response.body));
          if (response.statusCode == 200 &&
              ViewAccommodationdata.status == "1") {
            setState(() {
              isLoading = false;
            });

            List<Accommodation>? accommodations =
                ViewAccommodationdata.accommodation;
            if (accommodations != null && accommodations.isNotEmpty) {
              // Find accommodation with matching ID (widget.Acid)
              Accommodation? selectedAccommodation;
              for (var accommodation in accommodations) {
                if (accommodation.id == widget.Acid) {
                  selectedAccommodation = accommodation;
                  break; // Exit loop once a match is found
                }
              }

              if (selectedAccommodation != null) {
                // Set data to controllers and dynamically add TextEditingControllers
                setState(() {
                  _note.text = selectedAccommodation?.note ?? "";
                  _link.text = selectedAccommodation?.link ?? "";
                  _nuberofroom.text =
                      selectedAccommodation?.numberOfRooms ?? "";

                  // Combine guest names into a list and create controllers
                  List<String> guestNames = selectedAccommodation?.guest
                          ?.map((guest) => guest.name ?? "")
                          .toList() ??
                      [];
                  medicines.clear();
                  _medicineControllers.clear();

                  for (var guestName in guestNames) {
                    medicines.add({'name': guestName});
                    _medicineControllers.add(TextEditingController(
                        text: guestName)); // Pre-fill data
                  }
                });
              } else {
                // Handle case where the accommodation ID doesn't match (optional)
                buildErrorDialog(
                    context, 'Error', "Accommodation not found for this ID");
              }
            }
          }
          setState(() {
            isLoading = false;
          });
        });
      } else {
        buildErrorDialog(context, 'Error', "Internet Required");
      }
    });
  }

  addGuestFormToMap() async {
    if (_formKey.currentState!.validate()) {
      Setbutton = true;
      EasyLoading.show(status: 'Please Wait ...');

      // Combine main guest and additional guests using "name" as the key
      final List<Map<String, String>> allGuests = [
        {"name": _gusetname.text.trim()},
        ..._medicineControllers
            .map((controller) => {"name": controller.text.trim()})
      ];

      // Convert the parameters to the correct format
      final Map<String, dynamic> data = {
        "number_of_rooms": int.tryParse(_nuberofroom.text.trim()) ?? 0,
        // Ensure integer value
        "note": _note.text.trim(),
        // Ensure note is passed as a string
        "link": _link.text.trim(),
        // Ensure link is passed as a string
        "guest": allGuests,
        // Directly pass the guest list as an array of objects
      };

      // Convert the entire map to a JSON string
      String jsonBody = jsonEncode(data);

      print('jsonBody: $jsonBody'); // Debugging the jsonBody

      checkInternet().then((internet) async {
        if (internet) {
          Map<String, String> headers = {
            "Content-Type": "application/json",
          };

          try {
            final response = await taskprovider().Addmultipalguestapi(
              jsonBody,
            );

            AddGuestdata = AddGuestModel.fromJson(json.decode(response.body));

            if (response.statusCode == 200 && AddGuestdata?.status == "1") {
              Get.to(Accommodation_View());
              EasyLoading.showSuccess('Saved');
              setState(() {
                Setbutton = true;
                isLoading = false;
              });
            } else {
              print("API Response: ${AddGuestdata?.message ?? ""}");
              EasyLoading.showError('Submit Failed');
              setState(() {
                isLoading = false;
              });
            }
          } catch (e) {
            print('Error: $e');
            EasyLoading.showError('API call failed: $e');
            setState(() {
              isLoading = false;
            });
          }
        } else {
          buildErrorDialog(context, 'Error', "Internet Required");
        }
      });
    }
  }

  editGuestFormToMap(value) async {
    if (_formKey.currentState!.validate()) {
      Setbutton = true;
      EasyLoading.show(status: 'Please Wait ...');

      // Combine main guest and additional guests using "name" as the key
      final List<Map<String, String>> allGuests = [
        {"name": _gusetname.text.trim()},
        ..._medicineControllers
            .map((controller) => {"name": controller.text.trim()})
      ];

      // Convert the parameters to the correct format
      final Map<String, dynamic> data = {
        "number_of_rooms": int.tryParse(_nuberofroom.text.trim()) ?? 0,
        // Ensure integer value
        "note": _note.text.trim(),
        // Ensure note is passed as a string
        "link": _link.text.trim(),
        // Ensure link is passed as a string
        "guest": allGuests,
        // Directly pass the guest list as an array of objects
      };

      // Convert the entire map to a JSON string
      String jsonBody = jsonEncode(data);

      print('jsonBody: $jsonBody'); // Debugging the jsonBody

      checkInternet().then((internet) async {
        if (internet) {
          Map<String, String> headers = {
            "Content-Type": "application/json",
          };

          try {
            final response =
                await taskprovider().editmultipalguestapi(jsonBody, value);

            EditGuestdata = EditGuestModel.fromJson(json.decode(response.body));

            if (response.statusCode == 200 && EditGuestdata?.status == "1") {
              EasyLoading.showSuccess('edited Successfully');
              Get.to(Accommodation_View());
              setState(() {
                Setbutton = true;
                isLoading = false;
              });
            } else {
              print("API Response: ${EditGuestdata?.message ?? ""}");
              EasyLoading.showError('Submit Failed');
              setState(() {
                isLoading = false;
              });
            }
          } catch (e) {
            print('Error: $e');
            EasyLoading.showError('API call failed: $e');
            setState(() {
              isLoading = false;
            });
          }
        } else {
          buildErrorDialog(context, 'Error', "Internet Required");
        }
      });
    }
  }
}

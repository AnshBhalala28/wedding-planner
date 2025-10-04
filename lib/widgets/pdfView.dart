import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:wedding_planner/widgets/const.dart';

class PdfView extends StatefulWidget {
  final String? link;

  PdfView({Key? key, this.link}) : super(key: key);

  @override
  State<PdfView> createState() => _PdfViewState();
}

class _PdfViewState extends State<PdfView> {
  static var httpClient = HttpClient();
  bool isValidUrl = false;

  @override
  void initState() {
    super.initState();
    _checkLinkValidity(widget.link);
  }

  Future<void> _checkLinkValidity(String? url) async {
    if (url == null || !url.endsWith(".pdf")) {
      setState(() {
        isValidUrl = false;
      });
      return;
    }
    try {
      final response = await http.head(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {
          isValidUrl = true;
        });
      } else {
        setState(() {
          isValidUrl = false;
        });
      }
    } catch (e) {
      setState(() {
        isValidUrl = false;
      });
    }
  }

  Future<void> _downloadFile(String? url) async {
    if (url == null || !Uri.parse(url).isAbsolute) {
      // Corrected URL validation
      Fluttertoast.showToast(
        msg: 'Invalid PDF URL',
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 13.sp,
      );
      return;
    }

    try {
      EasyLoading.show(status: 'Downloading...');
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final fileName =
            'Downloaded_File_${DateTime.now().millisecondsSinceEpoch}.pdf';
        final documentsDirectory = await getApplicationDocumentsDirectory();
        final filePath = '${documentsDirectory.path}/$fileName';
        final file = File(filePath);
        await file.writeAsBytes(response.bodyBytes);
        EasyLoading.dismiss();
        EasyLoading.showSuccess('File downloaded successfully');
        Fluttertoast.showToast(
          msg: 'File downloaded to: $filePath',
          toastLength: Toast.LENGTH_SHORT,
          timeInSecForIosWeb: 1,
          backgroundColor: Color(0xff232323),
          textColor: Colors.white,
          fontSize: 13.sp,
        );
      } else {
        throw Exception('Failed to download file: ${response.statusCode}');
      }
    } catch (e) {
      print('Error downloading file: $e');
      EasyLoading.dismiss();
      EasyLoading.showError('Failed to download file');
      Fluttertoast.showToast(
        msg: 'Failed to download file',
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 1,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 13.sp,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: isValidUrl
          ? Column(
              children: [
                SizedBox(height: 5.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: Icon(Icons.arrow_back_ios_new_rounded,
                            color: buttoncolor, size: 20.sp),
                      ),
                      Text(
                        'PDF View',
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontFamily: 'task',
                          letterSpacing: 1,
                          color: buttoncolor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () => _downloadFile(widget.link!),
                        icon: Icon(CupertinoIcons.arrow_down,
                            size: 19.sp, color: buttoncolor),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 1.h),
                Expanded(
                  child: SfPdfViewer.network(
                    widget.link!,
                    onDocumentLoadFailed: (details) {
                      Fluttertoast.showToast(
                        msg: "Failed to load PDF: ${details.error}",
                        backgroundColor: Colors.red,
                        textColor: Colors.white,
                      );
                    },
                  ),
                ),
              ],
            )
          : Center(child: CircularProgressIndicator()),
    );
  }
}

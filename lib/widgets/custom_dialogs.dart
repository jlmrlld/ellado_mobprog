import 'package:cached_network_image/cached_network_image.dart';
import 'package:ellado_mogprog/constants.dart';
import 'package:ellado_mogprog/widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

customDialog(BuildContext context, {required title, required content}) {
  AlertDialog alertDialog = AlertDialog(
    title: Text(title),
    content: Text(content),
    actions: <Widget>[
      ElevatedButton(
        child: Text('Okay'),
        style: ElevatedButton.styleFrom(
          backgroundColor: FB_DARK_PRIMARY,
          foregroundColor: Colors.white,
        ),
        onPressed: () {
          Navigator.of(context).pop();
        },
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}

customOptionDialog(BuildContext context,
    {required title, required content, required Function onYes}) {
  AlertDialog alertDialog = AlertDialog(
    title: CustomFont(
      text: title,
      fontSize: 30.sp,
    ),
    content: CustomFont(text: content),
    actions: <Widget>[
      OutlinedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: CustomFont(text: 'No'),
      ),
      ElevatedButton(
        child: CustomFont(
          text: 'Yes',
          color: FB_TEXT_COLOR_WHITE,
        ),
        style: ElevatedButton.styleFrom(
            backgroundColor: FB_DARK_PRIMARY, foregroundColor: Colors.white),
        onPressed: () {
          Navigator.of(context).pop();
          onYes();
        },
      ),
    ],
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alertDialog;
    },
  );
}

// --- ENHANCEMENT 3 APPLIED BELOW ---
customShowImageDialog(BuildContext context, {required String imageUrl}) {
  // Check if it is a network URL or local asset
  bool isNetworkImage =
      imageUrl.startsWith('http') || imageUrl.startsWith('https');

  Dialog dialog = Dialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
    child: Container(
      height: 350.h,
      width: 300.w,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Stack(
        children: [
          // 1. DYNAMIC IMAGE RENDERER
          Center(
            child: Padding(
              padding: EdgeInsets.all(15.sp),
              child: isNetworkImage
                  ? CachedNetworkImage(
                      imageUrl: imageUrl,
                      progressIndicatorBuilder: (context, url, downloadProgress) =>
                          CircularProgressIndicator(
                        value: downloadProgress.progress,
                        color: FB_DARK_PRIMARY,
                      ),
                      errorWidget: (context, url, error) => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.error, size: 40.sp, color: Colors.grey),
                          Text("Failed to load",
                              style: TextStyle(fontSize: 12.sp))
                        ],
                      ),
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image),
                    ),
            ),
          ),

          // 2. CLOSE ICON
          Positioned(
            right: 5,
            top: 5,
            child: IconButton(
              icon: Icon(
                Icons.close,
                size: 25.sp,
                color: Colors.black,
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    ),
  );

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return dialog;
    },
  );
}
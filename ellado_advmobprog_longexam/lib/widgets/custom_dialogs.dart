import 'package:cached_network_image/cached_network_image.dart';
import 'package:ellado_mogprog/constants.dart';
import 'package:ellado_mogprog/widgets/custom_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

customDialog(BuildContext context, {required title, required content}) {
  final theme = Theme.of(context);

  AlertDialog alertDialog = AlertDialog(
    title: Text(
      title,
      style: TextStyle(
        color: theme.colorScheme.onSurface,
      ),
    ),
    content: Text(
      content,
      style: TextStyle(
        color: theme.colorScheme.onSurface,
      ),
    ),
    actions: <Widget>[
      ElevatedButton(
        child: Text('Okay'),
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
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
  final theme = Theme.of(context);

  AlertDialog alertDialog = AlertDialog(
    title: CustomFont(
      text: title,
      fontSize: 30.sp,
      color: theme.colorScheme.onSurface,
    ),
    content: CustomFont(
      text: content,
      color: theme.colorScheme.onSurface,
    ),
    actions: <Widget>[
      OutlinedButton(
        onPressed: () {
          Navigator.of(context).pop();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: theme.colorScheme.primary,
          side: BorderSide(
            color: theme.colorScheme.primary,
          ),
        ),
        child: CustomFont(
          text: 'No',
          color: theme.colorScheme.primary,
        ),
      ),
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: theme.colorScheme.primary,
          foregroundColor: theme.colorScheme.onPrimary,
        ),
        onPressed: () {
          Navigator.of(context).pop();
          onYes();
        },
        child: CustomFont(
          text: 'Yes',
          color: theme.colorScheme.onPrimary,
        ),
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
  final theme = Theme.of(context);

  // Check if it is a network URL or local asset
  bool isNetworkImage =
      imageUrl.startsWith('http') || imageUrl.startsWith('https');

  Dialog dialog = Dialog(
    backgroundColor: theme.colorScheme.surface,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
    child: Container(
      height: 350.h,
      width: 300.w,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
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
                        color: theme.colorScheme.primary,
                      ),
                      errorWidget: (context, url, error) => Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error, 
                            size: 40.sp, 
                            color: theme.colorScheme.onSurface.withOpacity(0.6)
                          ),
                          Text("Failed to load",
                              style: TextStyle(
                                fontSize: 12.sp,
                                color: theme.colorScheme.onSurface,
                              )
                            )
                        ],
                      ),
                      fit: BoxFit.contain,
                    )
                  : Image.asset(
                      imageUrl,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          Icon(Icons.broken_image, color: theme.colorScheme.onSurface),
                    ),
            ),
          ),

          // CLOSE ICON
          Positioned(
            right: 5,
            top: 5,
            child: IconButton(
              icon: Icon(
                Icons.close,
                size: 25.sp,
                color: theme.colorScheme.onSurface,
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
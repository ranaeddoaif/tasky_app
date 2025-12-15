import 'package:flutter/material.dart';

import '../widgets/custom_elevated_button.dart';

abstract class AppDialog {
  static void showLoadingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: Row(
          spacing: 15,
          children: [
            CircularProgressIndicator(color: Color(0xff5F33E1)),
            Text(
              'Loading...',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
          ],
        ),
      ),
    );
  }

  static void showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Error',
          style: TextStyle(
            color: Colors.red,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          message,
          style: TextStyle(
            color: Colors.black,
            fontSize: 15,
            fontWeight: FontWeight.w500,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          CustomElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            width: double.infinity,
            height: 48,
            text: 'Close',
          )
          // SizedBox(
          //   width: double.infinity,
          //   child: MaterialButton(
          //     onPressed: () => Navigator.of(context).pop(),
          //     color: Color(0xff5F33E1),
          //     height: 48,
          //     elevation: 7,
          //     shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          //     child: Text('Close', style: TextStyle(color: Colors.white)),
          //   ),
          // ),
        ],
      ),
    );
  }
}

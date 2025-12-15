import 'package:flutter/material.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/widgets/text_form_field_helper.dart';

class ShowModalBottomSheetWidget extends StatelessWidget {
  const ShowModalBottomSheetWidget({
    super.key,
    this.onTapFlag,
    this.onTapSend,
    this.onTapTimer,
    required this.taskDescription,
    required this.taskTitle,
  });

  final void Function()? onTapTimer;
  final void Function()? onTapFlag;
  final void Function()? onTapSend;
  final TextEditingController taskTitle;
  final TextEditingController taskDescription;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        top: 30,
        left: 18,
        right: 18,
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 20,
        children: [
          Text(
            "Add Task",
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xff282930),
            ),
          ),
          TextFormFieldHelper(
            controller: taskTitle,
            hint: "Do math homework",
            borderRadius: BorderRadius.circular(8),
          ),
          TextFormFieldHelper(
            controller: taskDescription,
            hint: "Description",
            borderRadius: BorderRadius.circular(8),
          ),
          Row(
            spacing: 15,
            children: [
              GestureDetector(
                onTap: onTapTimer,
                child: Image.asset(AssetsConstants.timerIcon),
              ),
              GestureDetector(
                onTap: onTapFlag,
                child: Image.asset(AssetsConstants.flagIcon),
              ),
              Spacer(),
              GestureDetector(
                onTap: onTapSend,
                child: Image.asset(AssetsConstants.sendIcon),
              ),
            ],
          ),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}

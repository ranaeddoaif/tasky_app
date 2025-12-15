import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/assets_constants.dart';
import '../../../../core/constants/colors_constants.dart';

class TaskWidget extends StatelessWidget {
  const TaskWidget({
    super.key,
    required this.isDone,
    required this.title,
    required this.date,
    required this.taskPriority,
    required this.onTapDelete,
    this.onTap,
    this.onChanged,
  });

  final String title;
  final int taskPriority;
  final DateTime date;
  final bool isDone;
  final void Function()? onTapDelete;
  final void Function()? onTap;


  final ValueChanged<bool?>? onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: ColorsConstants.secondaryBlackColor,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(10),
          color: Colors.transparent,
        ),
        child: Row(
          children: [
            Radio<bool>(
              value: true,
              groupValue: isDone ? true : null,
              onChanged: onChanged,
              activeColor: ColorsConstants.primaryPurpleColor,
              fillColor: MaterialStateProperty.resolveWith<Color?>(
                    (states) {
                  if (isDone) {
                    return ColorsConstants.primaryPurpleColor;
                  }
                  return null;
                },
              ),
              side: BorderSide(
                color: ColorsConstants.primaryPurpleColor,
                width: 2,
                strokeAlign: 2.5,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: const Color(0xff404147),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    decoration: isDone
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                Text(
                  DateFormat('dd MMM yyyy').format(date),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: ColorsConstants.secondaryBlackColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Container(
              width: 65,
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(vertical: 7),
              decoration: BoxDecoration(
                border: Border.all(
                  color: ColorsConstants.secondaryBlackColor.withAlpha(180),
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(10),
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AssetsConstants.flagIcon,
                    color: ColorsConstants.primaryPurpleColorWithOpacity,
                  ),
                  Text(
                    taskPriority.toString(),
                    style: const TextStyle(
                      color: Color(0xff404147),
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onTapDelete,
              child: Container(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                decoration: BoxDecoration(
                  border: Border.all(
                      color: ColorsConstants.secondaryBlackColor, width: 2),
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.transparent,
                ),
                child: Image.asset(
                  AssetsConstants.trashIcon,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

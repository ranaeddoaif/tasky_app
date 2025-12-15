import 'package:flutter/material.dart';

import '../../../../core/constants/assets_constants.dart';

class PriorityItemWidget extends StatelessWidget {
  const PriorityItemWidget({
    super.key,
    required this.index,
    required this.isSelected,
    required this.onTap
  });

  final int index;
  final bool isSelected;
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 10),
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 7),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? Colors.transparent : Color(0xff6e6a7c),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? Color(0xff5f33e1) : Colors.transparent,
        ),
        child: Column(
          children: [
            Image.asset(
              AssetsConstants.flagIcon,
              color: isSelected ? Colors.white : Color(0xff5f33e1),
            ),
            Text(
              index.toString(),
              style: TextStyle(
                color: isSelected ? Colors.white : Color(0xff404147),
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

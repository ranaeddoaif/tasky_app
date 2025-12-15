import 'package:flutter/material.dart';
import 'package:tasky_app/features/home/ui/widgets/priority_item_widget.dart';

import '../../../../core/widgets/custom_elevated_button.dart';

class ShowDialogPriority extends StatefulWidget {
  const ShowDialogPriority({required this.callback, super.key});

  final Function(int) callback;

  @override
  State<ShowDialogPriority> createState() => _ShowDialogPriorityState();
}

class _ShowDialogPriorityState extends State<ShowDialogPriority> {
  List<int> priorityList = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  int selectedPriority = 1;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Column(
        children: [
          Text(
            "Add priority",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color(0xff404147),
            ),
          ),
          Divider(
            color: Color(0xff979797),
            thickness: 2,
            radius: BorderRadius.circular(5),
            height: 32,
            endIndent: 20,
            indent: 20,
          ),
        ],
      ),
      content: Center(
        heightFactor: 1,
        child: Wrap(
          spacing: 10,
          children: priorityList
              .map(
                (index) => PriorityItemWidget(
                  index: index,
                  isSelected: index == selectedPriority ? true : false,
                  onTap: () {
                    selectedPriority = index;
                    widget.callback(selectedPriority);
                    setState(() {});
                  },
                ),
              )
              .toList(),
        ),
      ),
      actions: [
        Center(
          child: CustomElevatedButton(
            text: 'Done',
            height: 48,
            width: 56,
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );
  }
}

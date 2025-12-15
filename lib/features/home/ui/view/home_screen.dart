import 'package:flutter/material.dart';
import 'package:tasky_app/core/constants/assets_constants.dart';
import 'package:tasky_app/core/constants/colors_constants.dart';
import 'package:tasky_app/features/auth/data/firebase/task_firebase.dart';
import 'package:tasky_app/features/auth/data/models/task_model.dart';
import 'package:tasky_app/features/home/ui/view/task_details_screen.dart';
import '../widgets/selected_task_widget.dart';
import '../widgets/show_dialog_priority_widget.dart';
import '../widgets/show_modal_bottom_sheet_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  static const routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  var taskDescription = TextEditingController();
  var taskTitle = TextEditingController();
  var selectedDate = DateTime.now();
  var selectedPriority = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _appBarMethod(),
              SizedBox(height: 25),
              _searchWidget(),
              SizedBox(height: 15),
              Expanded(
                child: FutureBuilder<List<TaskModel>>(
                  future: TaskFirebase.getAllTasks(),
                  builder: (context, snapshot) {
                    if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          snapshot.error.toString(),
                          style: TextStyle(fontSize: 18, color: Colors.red),
                        ),
                      );
                    }
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    List<TaskModel> tasks = snapshot.data ?? [];

                    if (tasks.isEmpty) {
                      return _emptyScreenTask();
                    }

                    List<TaskModel> completedTasks =
                    tasks.where((task) => task.isDone == true).toList();
                    List<TaskModel> uncompletedTasks =
                    tasks.where((task) => task.isDone == false).toList();

                    return ListView(
                      children: [
                        if (uncompletedTasks.isNotEmpty) ...[
                          Text("Uncompleted",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          ...uncompletedTasks.map(
                                (task) => TaskWidget(
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                    TaskDetailsScreen.routeName);
                              },
                              title: task.title ?? "No title",
                              date: task.date ?? DateTime.now(),
                              isDone: task.isDone ?? false,
                              taskPriority: task.priority ?? 1,
                              onChanged: (value) async {
                                await TaskFirebase.updateTaskStatus(
                                    task.id!, value!);
                                setState(() {});
                              },
                              onTapDelete: () async {
                                await TaskFirebase.deleteTask(task.id!);
                                setState(() {});
                              },
                            ),
                          ),
                          const SizedBox(height: 25),
                        ],
                        if (completedTasks.isNotEmpty) ...[
                          Text("Completed",
                              style: TextStyle(
                                  fontSize: 18, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 10),
                          ...completedTasks.map(
                                (task) => TaskWidget(
                              onTap: () {
                                Navigator.of(context).pushNamed(
                                    TaskDetailsScreen.routeName);
                              },
                              title: task.title ?? "No title",
                              date: task.date ?? DateTime.now(),
                              isDone: task.isDone ?? true,
                              taskPriority: task.priority ?? 1,
                              onChanged: (value) async {
                                await TaskFirebase.updateTaskStatus(
                                    task.id!, value!);
                                setState(() {});
                              },
                              onTapDelete: () async {
                                await TaskFirebase.deleteTask(task.id!);
                                setState(() {});
                              },
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => ShowModalBottomSheetWidget(
              taskDescription: taskDescription,
              taskTitle: taskTitle,
              onTapFlag: () {
                showDialog(
                  context: context,
                  builder: (context) => ShowDialogPriority(
                    callback: (index) {
                      selectedPriority = index;
                    },
                  ),
                );
              },
              onTapSend: () async {
                await TaskFirebase.addTask(
                  TaskModel(
                    title: taskTitle.text,
                    description: taskDescription.text,
                    date: selectedDate,
                    priority: selectedPriority,
                  ),
                );
                setState(() {}); // يحدث الليست بعد الإضافة
              },
              onTapTimer: () async {
                DateTime? newDate = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime.now().add(Duration(days: 30)),
                  initialDate: DateTime.now(),
                );
                if (newDate != null) {
                  selectedDate = newDate;
                }
              },
            ),
          );
        },
        shape: CircleBorder(),
        backgroundColor: Color(0xff5F33E1),
        child: Icon(Icons.add, color: ColorsConstants.whiteColor, size: 30),
      ),
    );
  }

  Widget _searchWidget() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8),
      width: double.infinity,
      height: 48,
      decoration: BoxDecoration(
        border: Border.all(
          color: ColorsConstants.secondaryBlackColor,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
      ),
      child: Row(
        spacing: 15,
        children: [
          Image.asset(AssetsConstants.searchIcon),
          Text(
            'Search your tasks',
            style: TextStyle(
              color: ColorsConstants.secondaryBlackColor,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyScreenTask() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AssetsConstants.homeImage),
          SizedBox(height: 15),
          Text(
            'What do you want to do today?',
            style: TextStyle(
              color: Color(0xff24252C),
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Tap + to add your tasks',
            style: TextStyle(
              color: Color(0xff24252C),
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _appBarMethod() {
    return Row(
      children: [
        GestureDetector(
          child: Image(image: AssetImage(AssetsConstants.taskyHomeLogo)),
        ),
        const Spacer(),
        Image(image: AssetImage(AssetsConstants.logOutIcon)),
        const SizedBox(width: 5),
        Text(
          'Log out',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: Colors.red,
          ),
        ),
      ],
    );
  }
}

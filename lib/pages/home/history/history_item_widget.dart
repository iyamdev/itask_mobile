import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/utils/app_navigation.dart';

import 'task_detail_page.dart';

class HistoryItemWidget extends StatelessWidget {
  final TaskLog task;
  const HistoryItemWidget({
    Key? key,
    required this.task,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        AppNavigation.push(context, TaskDetailPage(task: task));
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade100,
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  DateFormat('dd MMM yyyy').format(task.date),
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  task.status,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            Text(
              task.task.name,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Deskripsi : ${task.task.description ?? "-"}',
              style: const TextStyle(),
            ),
          ],
        ),
      ),
    );
  }
}

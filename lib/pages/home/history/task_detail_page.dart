import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tugasku/consts/app_consts.dart';
import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/widgets/forms/text_form_widget.dart';
import 'package:tugasku/widgets/text/label_widget.dart';

class TaskDetailPage extends StatefulWidget {
  final TaskLog task;
  const TaskDetailPage({
    super.key,
    required this.task,
  });

  @override
  State<TaskDetailPage> createState() => _TaskDetailPageState();
}

class _TaskDetailPageState extends State<TaskDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          children: [
            Text(widget.task.task.name),
            Text(
              widget.task.status,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.green,
              ),
            )
          ],
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                DateFormat('dd MMM yyyy').format(widget.task.date),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: Colors.grey,
                ),
              ),
              TextFormWidget(
                label: 'Deskripsi',
                controller: TextEditingController(
                    text: widget.task.task.description ?? '-'),
                enabled: false,
              ),
              TextFormWidget(
                label: 'Date',
                controller: TextEditingController(
                    text:
                        '${DateFormat('dd MMM yyyy').format(widget.task.task.startDate)} - ${DateFormat('dd MMM yyyy').format(widget.task.task.endDate)}'),
                enabled: false,
              ),
              TextFormWidget(
                label: 'Is Repeat',
                controller: TextEditingController(
                    text: widget.task.task.isRepeat == 1 ? 'Ya' : 'Tidak'),
                enabled: false,
              ),
              TextFormWidget(
                label: 'Repeat Days',
                isArea: true,
                controller: TextEditingController(
                    text: widget.task.task.repeatDays
                        .map((e) {
                          return {
                            '1': 'Senin',
                            '2': 'Selasa',
                            '3': 'Rabu',
                            '4': 'Kamis',
                            '5': 'Jumat',
                            '6': 'Sabtu',
                            '7': 'Minggu',
                          }[e];
                        })
                        .toList()
                        .join(', ')),
                enabled: false,
              ),
              TextFormWidget(
                label: 'Catatan',
                isArea: true,
                enabled: false,
                controller: TextEditingController(
                  text: widget.task.note ?? '-',
                ),
              ),
              const LabelWidget(label: 'Foto', bold: false),
              if (widget.task.photoUrl != null)
                Image.network(
                  "${AppConsts.storageUrl}/${widget.task.photoUrl}",
                  height: 200,
                  width: 200,
                )
              else
                const Text('Tidak ada bukti foto pada tugas ini'),
              const SizedBox(height: 5),
            ],
          ),
        ),
      ),
    );
  }
}

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:tugasku/models/task/task_response.dart';
import 'package:tugasku/pages/home/history/bloc/history_bloc.dart';
import 'package:tugasku/pages/home/home/bloc/update_task_bloc.dart';
import 'package:tugasku/utils/app_toast.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:tugasku/widgets/forms/text_form_widget.dart';
import 'package:tugasku/widgets/text/label_widget.dart';

import 'bloc/task_bloc.dart';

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
  final _picker = ImagePicker();
  XFile? pickedImage;
  bool _isLoading = false;
  final _noteController = TextEditingController();

  @override
  void dispose() {
    _noteController.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task.task.name),
        centerTitle: true,
      ),
      body: BlocListener<UpdateTaskBloc, UpdateTaskState>(
        listener: (context, state) {
          if (state is SuccessUpdateTask) {
            setState(() => _isLoading = false);
            AppToast.snackBar(context, 'Berhasil menyelesaikan tugas');
            context.read<TaskBloc>().add(const TaskEvent.loadTask());
            context
                .read<HistoryBloc>()
                .add(const HistoryEvent.loadHistory(page: 1));
            Navigator.pop(context);
          } else if (state is FailedUpdateTask) {
            setState(() => _isLoading = false);
            AppToast.snackBar(context, 'Gagal menyelesaikan tugas');
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 24,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  DateFormat('dd MMM yyyy').format(widget.task.date.toLocal()),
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
                  controller: _noteController,
                ),
                const LabelWidget(label: 'Foto', bold: false),
                if (pickedImage == null)
                  IconButton(
                    onPressed: () async {
                      final XFile? pickedFile =
                          await _picker.pickImage(source: ImageSource.camera);
                      if (pickedFile != null) {
                        setState(() {
                          pickedImage = pickedFile;
                        });
                      }
                    },
                    icon: const Icon(Icons.image, size: 100),
                  )
                else
                  InkWell(
                    child: Image.file(
                      File(pickedImage!.path),
                      height: 100,
                      width: 100,
                    ),
                  ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.maxFinite,
                  child: FormButtonWidget(
                    text: 'Selesaikan Tugas',
                    isLoading: _isLoading,
                    onPressed: () {
                      FocusScope.of(context).requestFocus(FocusNode());
                      if (pickedImage == null) {
                        AppToast.snackBar(
                            context, 'Silahkan foto bukti tugas Anda');
                        return;
                      }
                      setState(() => _isLoading = true);
                      context.read<UpdateTaskBloc>().add(
                            UpdateTaskEvent.updateTask(
                              taskId: widget.task.id,
                              note: _noteController.text,
                              image: File(pickedImage!.path),
                            ),
                          );
                    },
                  ),
                ),
                const SizedBox(height: 5),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

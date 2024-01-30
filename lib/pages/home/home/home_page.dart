import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:itask/pages/home/home/bloc/task_bloc.dart';
import 'package:itask/widgets/forms/form_button_widget.dart';

import 'task_item_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    Future.microtask(
      () => context.read<TaskBloc>().add(const TaskEvent.loadTask()),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tugas'),
        centerTitle: true,
      ),
      body: BlocBuilder<TaskBloc, TaskState>(
        builder: (context, state) {
          if (state is InitialLoadTask) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is FailedLoadTask) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Gagal Mengambil Data'),
                  const SizedBox(height: 8),
                  FormButtonWidget(
                    text: 'Coba Lagi',
                    onPressed: () {
                      context.read<TaskBloc>().add(const TaskEvent.loadTask());
                    },
                  ),
                ],
              ),
            );
          } else if (state is SuccessLoadTask) {
            if(state.data.isEmpty){
              return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Semua Tugas Anda sudah diselesai'),
                ],
              ),
            );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 12,
              ),
              itemCount: state.data.length,
              itemBuilder: (context, index) {
                return TaskItemWidget(task: state.data[index]);
              },
              separatorBuilder: (context, index) => const SizedBox(height: 8),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

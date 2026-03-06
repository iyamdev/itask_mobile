import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/pages/home/home/bloc/task_bloc.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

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

  final _refreshController = RefreshController(initialRefresh: false);
  void _onRefresh() async {
    context.read<TaskBloc>().add(const TaskEvent.loadTask());
    _refreshController.refreshCompleted();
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
            return SmartRefresher(
              enablePullDown: true,
              enablePullUp: false,
              controller: _refreshController,
              onRefresh: _onRefresh,
              header: const WaterDropHeader(),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 100),
                    const Text('Gagal Mengambil Data'),
                    const SizedBox(height: 8),
                    FormButtonWidget(
                      text: 'Coba Lagi',
                      onPressed: () {
                        _onRefresh();
                      },
                    ),
                  ],
                ),
              ),
            );
          } else if (state is SuccessLoadTask) {
            if (state.data.isEmpty) {
              return SmartRefresher(
                enablePullDown: true,
                enablePullUp: false,
                controller: _refreshController,
                onRefresh: _onRefresh,
                header: const WaterDropHeader(),
                child: const SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 100),
                      Text('Semua Tugas Anda sudah diselesai'),
                    ],
                  ),
                ),
              );
            }
            return SmartRefresher(
              enablePullDown: true,
              enablePullUp: false,
              controller: _refreshController,
              onRefresh: _onRefresh,
              header: const WaterDropHeader(),
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  return TaskItemWidget(task: state.data[index]);
                },
                separatorBuilder: (context, index) => const SizedBox(height: 8),
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

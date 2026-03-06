import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tugasku/pages/home/history/bloc/history_bloc.dart';
import 'package:tugasku/pages/home/history/history_item_widget.dart';
import 'package:tugasku/widgets/forms/form_button_widget.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    Future.microtask(
      () => context
          .read<HistoryBloc>()
          .add(const HistoryEvent.loadHistory(page: 1)),
    );
    super.initState();
  }

  final _refreshController = RefreshController(initialRefresh: false);
  void _onRefresh() async {
    context.read<HistoryBloc>().add(const HistoryEvent.loadHistory(page: 1));
    _refreshController.refreshCompleted();
  }

  void _onLoading(int page) async {
    context.read<HistoryBloc>().add(HistoryEvent.loadHistory(page: page));
    _refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('History'),
        centerTitle: true,
      ),
      body: BlocBuilder<HistoryBloc, HistoryState>(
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
                      context
                          .read<HistoryBloc>()
                          .add(const HistoryEvent.loadHistory(page: 1));
                    },
                  ),
                ],
              ),
            );
          } else if (state is SuccessLoadTask) {
            if (state.data.isEmpty) {
              return const Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Tidak ditemukan history tugas'),
                  ],
                ),
              );
            }
            return SmartRefresher(
              enablePullDown: true,
              enablePullUp: state.page < state.lastPage,
              header: const WaterDropHeader(),
              footer: CustomFooter(
                builder: (BuildContext context, LoadStatus? mode) {
                  Widget body;
                  if (mode == LoadStatus.idle) {
                    body = const Text("pull up load");
                  } else if (mode == LoadStatus.loading) {
                    body = const CupertinoActivityIndicator();
                  } else if (mode == LoadStatus.failed) {
                    body = const Text("Load Failed!Click retry!");
                  } else if (mode == LoadStatus.canLoading) {
                    body = const Text("release to load more");
                  } else {
                    body = const Text("No more Data");
                  }
                  return SizedBox(
                    height: 55.0,
                    child: Center(child: body),
                  );
                },
              ),
              controller: _refreshController,
              onRefresh: _onRefresh,
              onLoading: () {
                _onLoading(state.page + 1);
              },
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 12,
                ),
                itemCount: state.data.length,
                itemBuilder: (context, index) {
                  return HistoryItemWidget(task: state.data[index]);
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

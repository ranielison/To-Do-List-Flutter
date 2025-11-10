import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_flutter/app/core/theme/app_colors.dart';

import 'package:to_do_flutter/app/presentation/home/bloc/home_bloc.dart';
import 'package:to_do_flutter/app/presentation/home/widgets/filter_selector.dart';
import 'package:to_do_flutter/app/presentation/home/widgets/new_task_dialog.dart';
import 'package:to_do_flutter/app/presentation/home/widgets/task_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  @override
  Widget build(BuildContext context) {
    final bloc = BlocProvider.of<HomeBloc>(context);

    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        title: Text('To do list', style: TextStyle(color: AppColors.white)),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            if (state is HomeSuccess) {
              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 12.0),
                    child: FilterSelector(
                      filter: state.selectedFilter,
                      onChangeFilter: (filter) {
                        bloc.add(OnFilterTasksEvent(filter: filter));
                      },
                    ),
                  ),
                  Expanded(
                    child: state.isFiltered
                        ? ListView.builder(
                            itemCount: state.filteredTasks.length,
                            itemBuilder: (context, index) {
                              final item = state.filteredTasks[index];

                              return TaskItem(
                                task: item,
                                onChanged: (_) {
                                  bloc.add(ToggleTaskEvent(item.id));
                                },

                                onDeleteItem: () {
                                  bloc.add(DeleteTaskEvent(item.id));
                                },
                              );
                            },
                          )
                        : AnimatedList(
                            key: _listKey,
                            initialItemCount: state.tasks.length,
                            itemBuilder: (context, index, animation) {
                              final item = state.tasks[index];

                              return SizeTransition(
                                sizeFactor: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: TaskItem(
                                    task: item,
                                    onChanged: (_) {
                                      bloc.add(ToggleTaskEvent(item.id));
                                    },
                                    onDeleteItem: () {
                                      _listKey.currentState?.removeItem(
                                        index,
                                        (context, anim) => SizeTransition(
                                          sizeFactor: anim,
                                          child: FadeTransition(
                                            opacity: anim,
                                            child: TaskItem(
                                              task: item,
                                              onChanged: (_) {},
                                              onDeleteItem: () {},
                                            ),
                                          ),
                                        ),
                                        duration: const Duration(
                                          milliseconds: 300,
                                        ),
                                      );

                                      // Depois remove do estado
                                      Future.delayed(
                                        const Duration(milliseconds: 300),
                                        () {
                                          bloc.add(DeleteTaskEvent(item.id));
                                        },
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              );
            }

            return const SizedBox();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryColor,
        shape: const CircleBorder(),
        child: Icon(Icons.add, color: AppColors.white),
        onPressed: () async {
          final result = await showDialog(
            context: context,
            builder: (context) => const NewTaskDialog(),
          );

          if (result != null) {
            bloc.add(AddNewTaskEvent(title: result));

            Future.delayed(const Duration(milliseconds: 100), () {
              _listKey.currentState?.insertItem(0);
            });
          }
        },
      ),
    );
  }
}

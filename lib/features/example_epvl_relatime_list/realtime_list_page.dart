import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../app/app_router.dart';
import '../../core/ui/app_bar.dart';
import 'realtime_list_cubit.dart';
import 'realtime_list_ui.dart';

class HomeEntry extends AppEntry {
  // final String userName;
  // final int unreadCount;

  // HomeEntry({
  //   required this.userName,
  //   required this.unreadCount,
  // });

  @override
  Widget build() {
    return RealtimeListPage(
      // userName: userName,
      // unreadCount: unreadCount,
    );
  }
}

class RealtimeListPage extends StatelessWidget {
  const RealtimeListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => RealtimeListCubit()..start(),
      child: BlocBuilder<RealtimeListCubit, RealtimeListState>(
        builder: (context, state) {
          return Scaffold(
            appBar: MyAppBar.build(title: 'List'),
            body: SafeArea(child: _buildBody(state)),
          );
        },
      ),
    );
  }

  Widget _buildBody(RealtimeListState state) {
    if (state is RealtimeLoaded) {
      return RealtimeListUI(items: state.items);
    }
    return const Center(child: CircularProgressIndicator());
  }
}

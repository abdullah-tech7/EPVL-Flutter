import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/ui/app_bar.dart';
import 'view.dart';
import 'logic.dart';

class XaPage extends StatelessWidget {
  const XaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => XaCubit()..start(),
      child: BlocBuilder<XaCubit, XaState>(
        builder: (context, state) {
          return Scaffold(
            appBar: MyAppBar.build(title: "EPVL".tr()),
            body: SafeArea(child: XaView()),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/core/di/module.dart';
import 'package:project/features/azkar/presentation/widgets/azkar_body.dart';

import '../../../../core/widgets/custom_app_bar.dart';
import '../cubits/azkar_cubit/azkar_cubit.dart';

final class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> {
  @override
  void initState() {
    super.initState();
    // Use global cubit and fetch if not already loaded
    final azkarCubit = instance.get<AzkarCubit>();
    if (azkarCubit.state is! AzkarLoaded) {
      azkarCubit.getAzkar();
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: instance.get<AzkarCubit>(),
      child: Scaffold(
        appBar: CustomAppBar(title: "الأذكار"),
        body: AzkarBody(),
      ),
    );
  }
}

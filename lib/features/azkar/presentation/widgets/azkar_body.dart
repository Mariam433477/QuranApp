import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:project/features/azkar/presentation/cubits/azkar_cubit/azkar_cubit.dart';

import 'azlar_card.dart';

final class AzkarBody extends StatelessWidget {
  const AzkarBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AzkarCubit, AzkarState>(
      builder: (context, state) {
        if (state is AzkarLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is AzkarLoaded) {
          return ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
            separatorBuilder: (context, index) => const Gap(12),
            itemCount: 6,
            itemBuilder: (context, index) {
              return AzlarCard(azkar: state.azkar.allAzkarLists[index]);
            },
          );
        } else {
          return const Center(child: Text("Error"));
        }
      },
    );
  }
}

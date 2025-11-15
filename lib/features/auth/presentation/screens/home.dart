//   import 'package:day5_part4/features/auth/presentation/cubit/auth_cubit.dart';
// import 'package:day5_part4/features/auth/presentation/cubit/auth_state.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class MyHomePage extends StatelessWidget {
//   const MyHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             ElevatedButton(
//               onPressed: () =>
//                   context.read<AuthCubit>().login('emilys', 'emilyspass'),
//               child: Text('Login'),
//             ),
//             BlocConsumer<AuthCubit, AuthState>(
//               builder: (context, state) {
//                 if (state is AuthLoading) {
//                   return CircularProgressIndicator();
//                 } else {
//                   return SizedBox();
//                 }
//               },
//               listenWhen: (previous, current) =>
//               current is Authenticated || current is AuthError,
//               listener: (context, state) {
//                 if (state is Authenticated) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     SnackBar(
//                       content: Text(
//                         'Welcome ${state.response.firstName} ${state.response.lastName}',
//                       ),
//                     ),
//                   );
//                 } else if (state is AuthError) {
//                   ScaffoldMessenger.of(
//                     context,
//                   ).showSnackBar(SnackBar(content: Text(state.message)));
//                 }
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
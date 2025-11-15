//
// import 'package:day5_part4/core/network/api_result.dart';
// import 'package:day5_part4/features/auth/data/model/login_request.dart';
// import 'package:day5_part4/features/auth/data/model/login_response.dart';
// import 'package:day5_part4/features/auth/domain/use_cases/login_use_case.dart';
// import 'package:day5_part4/features/auth/presentation/cubit/auth_state.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
//
// class AuthCubit extends Cubit<AuthState>{
//   final LoginUseCase _loginUseCase;
//   AuthCubit(this._loginUseCase):super(AuthInitial());
//
//   Future<void> login(String username, String password) async {
//     emit(AuthLoading());
//     ApiResult<LoginResponse> result = await _loginUseCase(
//       LoginRequest(username: username, password: password),
//     );
//     if (result is ApiSuccess<LoginResponse>) {
//       emit(Authenticated(result.data));
//     } else {
//       emit(AuthError((result as ApiFailure).exception.message));
//     }
//   }
// }
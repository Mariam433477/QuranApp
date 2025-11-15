//
// import 'package:day5_part4/core/network/api_result.dart';
// import 'package:day5_part4/core/network/api_service.dart';
// import 'package:day5_part4/features/auth/data/model/login_request.dart';
// import 'package:day5_part4/features/auth/data/model/login_response.dart';
//
// import '../../domain/repository/auth_repository.dart';
//
// class AuthRepositoryImpl implements AuthRepository{
//   final ApiService _apiService;
//
//   AuthRepositoryImpl(this._apiService);
//   @override
//   Future<ApiResult<LoginResponse>> loginRemote(LoginRequest request) {
//     return _apiService.login(request);
//   }
//
// }
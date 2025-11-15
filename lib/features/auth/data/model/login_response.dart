// import 'package:json_annotation/json_annotation.dart';
//
// part 'login_response.g.dart';
// @JsonSerializable()
// class LoginResponse {
//   final int id;
//   final String username;
//   final String email;
//   final String firstName;
//   final String lastName;
//   final String gender;
//   final String? image;
//   @JsonKey(name:'accessToken')
//   final String token;
//   final String refreshToken;
//
//   LoginResponse({
//     required this.id,
//     required this.username,
//     required this.email,
//     required this.firstName,
//     required this.lastName,
//     required this.gender,
//     this.image,
//     required this.token,
//     required this.refreshToken,
//   });
//   factory LoginResponse.fromJson(Map<String, dynamic> json)=>_$LoginResponseFromJson(json);
//   // // من JSON إلى Object
//   // factory LoginResponse.fromJson(Map<String, dynamic> json) {
//   //   return LoginResponse(
//   //     id: json['id'],
//   //     username: json['username'],
//   //     email: json['email'],
//   //     firstName: json['firstName'],
//   //     lastName: json['lastName'],
//   //     gender: json['gender'],
//   //     image: json['image'],
//   //     token: json['accessToken'],
//   //     refreshToken: json['refreshToken'],
//   //   );
//   // }
//   //
//   // // من Object إلى JSON
//   // Map<String, dynamic> toJson() {
//   //   return {
//   //     'id': id,
//   //     'username': username,
//   //     'email': email,
//   //     'firstName': firstName,
//   //     'lastName': lastName,
//   //     'gender': gender,
//   //     'image': image,
//   //     'accessToken': token,
//   //     'refreshToken': refreshToken,
//   //   };
//   // }
// }
// /*
// json serializable +freezed
//  */
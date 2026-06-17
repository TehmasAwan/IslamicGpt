class LoginResponse {
  final bool succeeded;
  final String message;
  final AuthData? data;
  final int httpStatusCode;

  LoginResponse({
    required this.succeeded,
    required this.message,
    this.data,
    required this.httpStatusCode,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      succeeded: json['succeeded'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null ? AuthData.fromJson(json['data']) : null,
      httpStatusCode: json['httpStatusCode'] ?? 500,
    );
  }
}

class AuthData {
  final String accessToken;
  final String tokenType;
  final String firstName;
  final String lastName;
  final int userId;
  final String email;

  AuthData({
    required this.accessToken,
    required this.tokenType,
    required this.firstName,
    required this.lastName,
    required this.userId,
    required this.email,
  });

  factory AuthData.fromJson(Map<String, dynamic> json) {
    return AuthData(
      accessToken: json['access_token'] ?? json['accessToken'] ?? '',
      tokenType: json['token_type'] ?? json['tokenType'] ?? '',
      firstName:
          json['First_Name'] ?? json['first_name'] ?? json['firstName'] ?? '',
      lastName:
          json['Last_Name'] ?? json['last_name'] ?? json['lastName'] ?? '',
      userId: json['user_id'] ?? json['userId'] ?? 0,
      email: json['email'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'token_type': tokenType,
      'First_Name': firstName,
      'Last_Name': lastName,
      'user_id': userId,
      'email': email,
    };
  }
}

class SignupRequest {
  final String firstname;
  final String lastname;
  final String email;
  final String password;

  SignupRequest({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'firstname': firstname,
      'lastname': lastname,
      'email': email,
      'password': password,
    };
  }
}

class Login {
  int? code;
  bool? status;
  String? token;
  int? userID;
  String? userEmail;
  String? message;

  Login({
    this.code,
    this.status,
    this.token,
    this.userID,
    this.userEmail,
    this.message,
  });

  factory Login.fromJson(Map<String, dynamic> obj) {
    final dynamic data = obj['data'];
    final Map<String, dynamic>? dataMap =
        data is Map<String, dynamic> ? data : null;
    final dynamic user = dataMap?['user'];
    final Map<String, dynamic>? userMap =
        user is Map<String, dynamic> ? user : null;

    return Login(
      code: obj['code'] is int
          ? obj['code'] as int
          : int.tryParse(obj['code']?.toString() ?? ''),
      status: obj['status'] is bool ? obj['status'] as bool : null,
      token: dataMap?['token']?.toString(),
      userID: userMap != null && userMap['id'] != null
          ? (userMap['id'] is int
              ? userMap['id'] as int
              : int.tryParse(userMap['id'].toString()))
          : null,
      userEmail: userMap?['email']?.toString(),
      message: data is String ? data : null,
    );
  }
}

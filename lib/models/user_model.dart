class UserModel {
  final String? email;
  final String? password;
  final String? indexNo;
  final String? contactNumber;
  final String? photoUrl;
  final String? token;
  final String? userType;

  UserModel(
      {this.email,
      this.password,
      this.indexNo,
      this.contactNumber,
      this.photoUrl,
      this.token,
      this.userType});

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'indexNo': indexNo,
      'contactNumber': contactNumber,
      'photoUrl': photoUrl,
      'token': token,
      'userType': userType
    };
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'],
      password: json['password'],
      indexNo: json['indexNo'],
      contactNumber: json['contactNumber'],
      photoUrl: json['photoUrl'],
      token: json['token'],
      userType: json['userType'],
    );
  }
}

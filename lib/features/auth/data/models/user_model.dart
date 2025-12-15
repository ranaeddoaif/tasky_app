class UserModel {
  String? email;
  String? password;
  String? id;
  String? userName;

  UserModel({this.userName, this.email, this.password, this.id});

  UserModel.fromJson(Map<String,dynamic> json) : this(
    email: json['email'],
    password: json['password'],
    userName: json['userName'],
    id: json['id']
  );

  Map<String,dynamic> toJson() => {
    'email' : email,
    'password' : password,
    'userName' : userName,
    'id' : id,
  };
}

class HomeModel {
  String? username;
  String? email;
  String? urlAvatar;

  HomeModel({this.username, this.email, this.urlAvatar});

  HomeModel.fromJson(Map<String, dynamic> json) {
    username = json['username'];
    email = json['email'];
    urlAvatar = json['urlAvatar'];
  }

}

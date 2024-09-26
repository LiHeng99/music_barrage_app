class User{
  int id;
  String uuid;
  String username;
  String password;
  // 无参构造函数
  User()
      : id = 0,
        uuid = '',
        username = '',
        password = '';


  User.withDetails({
    required this.id,
    required this.uuid,
    required this.username,
    required this.password,
  });

  // 将对象转换为 JSON 的方法
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'username': username,
      'password': password,
    };
  }
  // 从 JSON 转换为对象的工厂方法
  factory User.fromJson(Map<String, dynamic> json) {
    return User.withDetails(
      id: json['id'],
      uuid: json['uuid'],
      username: json['username'],
      password: json['password'],
    );
  }


  List<User> getTestData(){
    List<User> userList = [
      User.withDetails(
        id: 1,
        uuid: '11111111',
        username: 'Admin',
        password: '123456',
      ),
    ];
    return userList;
  }

}


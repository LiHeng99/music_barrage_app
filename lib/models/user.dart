class User {
  final int id;
  final String uuid;
  final String username;
  final String nickName;
  final String createdAt;
  final String updatedAt;
  final int enable;
  final String sideMode;
  final String headerImg;
  final String bgImg;
  final String phone;
  final String email;
  final int? vip;
  final int? vipLevel;
  final int createdBy;
  final int updatedBy;
  final int deletedBy;

  User({
    required this.id,
    required this.uuid,
    required this.username,
    required this.nickName,
    required this.createdAt,
    required this.updatedAt,
    required this.enable,
    required this.sideMode,
    required this.headerImg,
    required this.bgImg,
    required this.phone,
    required this.email,
    this.vip,
    this.vipLevel,
    required this.createdBy,
    required this.updatedBy,
    required this.deletedBy,
  });

  // 从 JSON 数据转换为 User 对象
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['ID'] ?? 0,
      uuid: json['uuid'] ?? '',
      username: json['username'] ?? '',
      nickName: json['nickName'] ?? '',
      createdAt: json['CreatedAt'] ?? '',
      updatedAt: json['UpdatedAt'] ?? '',
      enable: json['enable'] ?? 0,
      sideMode: json['sideMode'] ?? '',
      headerImg: json['headerImg'] ?? '',
      bgImg: json['bgImg'] ?? '',
      phone: json['phone'] ?? '',
      email: json['email'] ?? '',
      vip: json['vip'], // 允许 null
      vipLevel: json['vipLevel'], // 允许 null
      createdBy: json['CreatedBy'] ?? 0,
      updatedBy: json['UpdatedBy'] ?? 0,
      deletedBy: json['DeletedBy'] ?? 0,
    );
  }

  // 将 User 对象转换为 JSON 数据
  Map<String, dynamic> toJson() {
    return {
      'ID': id,
      'uuid': uuid,
      'username': username,
      'nickName': nickName,
      'CreatedAt': createdAt,
      'UpdatedAt': updatedAt,
      'enable': enable,
      'sideMode': sideMode,
      'headerImg': headerImg,
      'bgImg': bgImg,
      'phone': phone,
      'email': email,
      'vip': vip,
      'vipLevel': vipLevel,
      'CreatedBy': createdBy,
      'UpdatedBy': updatedBy,
      'DeletedBy': deletedBy,
    };
  }
}

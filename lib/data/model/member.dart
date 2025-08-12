
import 'package:equatable/equatable.dart';

class MemberModel extends Equatable{
  final String? id;
  final String? name;
  final String? email;
  final String? role;
  final String? image;
  final String? createdAt;
  final String? updatedAt;
  final String ?loginAt;
  final String ?status;

  const MemberModel({
    this.id,
    this.name,
    this.email,
    this.role,
    this.image,
    this.createdAt,
    this.updatedAt,
    this.loginAt,
    this.status
  });
  @override
  List<Object?> get props => [
    id,
    name,
    email,
    role,
    image,
    createdAt,
    updatedAt,
    loginAt,
    status
  ];
  /// from json
  factory MemberModel.fromJson(Map<String, dynamic> json) {
    return MemberModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      image: json['image'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      loginAt: json['login_at'],
      status: json['status'],
    );
  }
  /// to json
  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'role': role,
    'image': image,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'login_at': loginAt,
    'status': status,
  };
}
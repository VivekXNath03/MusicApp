import 'dart:convert';

import 'package:my_app/domain/entities/auth/user_entity.dart';

class CurrentUserModel {
  
  String ? name; 
  String ? email; 
  String ? imageUrl;
  CurrentUserModel({
   
    this.name,
    this.email,
    this.imageUrl,
  });
  




  CurrentUserModel copyWith({
    String ? fullName,
    String ? email,
    String ? imageUrl,
  }) {
    return CurrentUserModel(
      name: name ?? this.name,
      email: email ?? this.email,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }

  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
  
    if(name != null){
      result.addAll({'name': name});
    }
    if(email != null){
      result.addAll({'email': email});
    }
    if(imageUrl != null){
      result.addAll({'imageUrl': imageUrl});
    }
  
    return result;
  }

  factory CurrentUserModel.fromMap(Map<String, dynamic> map) {
    return CurrentUserModel(
      name: map['name'] != null ? map['name'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      imageUrl: map['imageUrl'] != null ? map['imageUrl'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory CurrentUserModel.fromJson(String source) => CurrentUserModel.fromMap(json.decode(source));

  @override
  String toString() => 'CurrentUserModel(name: $name, email: $email, imageUrl: $imageUrl)';

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is CurrentUserModel &&
      other.name == name &&
      other.email == email &&
      other.imageUrl == imageUrl;
  }

  @override
  int get hashCode => name.hashCode ^ email.hashCode ^ imageUrl.hashCode;
 }

extension CurrentUserModelX on CurrentUserModel {
  UserEntity toEntity() {
    return UserEntity(
      fullName: name ?? '',
      email: email ?? '',
      imageUrl: imageUrl ?? '',
    );
  }
}

  
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_app/data/models/auth/current_user_model.dart';
import 'package:my_app/data/models/auth/signin_user_model.dart';

import 'package:my_app/data/models/auth/user_model.dart';
import 'package:my_app/domain/entities/auth/user_entity.dart';

abstract class AuthFirebaseService { 
  Future<Either> signIn( SignInUserModel user);
  Future<Either> signUp(UserModel user);
  Future<Either> getUser();
  Future<void> signOut();
}

class AuthFireBaseServiceImpl implements AuthFirebaseService {
  @override
  Future<Either> signIn(SignInUserModel user) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: user.email, password: user.password);

      return Right("Sign in successful");

    } on FirebaseAuthException catch(e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided.');
      }
    } catch (e) {
      print(e);
    }

    throw Exception('Failed to sign in');
  }


  @override
  Future<void> signOut()async {
    
    await FirebaseAuth.instance.signOut();

  }

  @override
  Future<Either> signUp(UserModel user) async{
    try {
     var data =  await FirebaseAuth.instance.createUserWithEmailAndPassword(email: user.email, password: user.password);

       await FirebaseFirestore.instance.collection('Users').doc(data.user?.uid).set({
        'uid': data.user?.uid,
        'name': user.fullName,
        'email': user.email,
        'createdAt': DateTime.now().toIso8601String(), 
      });

      return Right("Sign up successful");

    } on FirebaseAuthException catch(e) {
      if (e.code == 'weak-password') {
        print('The password provided is too weak.');
      } else if (e.code == 'email-already-in-use') {
        print('The account already exists for that email.');
      }
    } catch (e) {
      print(e);
    }
    return Left(Exception('Failed to sign up'));
  }
  
  @override
  Future<Either> getUser() async {
    try {
      final firebaseAuth = FirebaseAuth.instance;
      final firestore = FirebaseFirestore.instance;
      final uid = firebaseAuth.currentUser?.uid;
      if (uid == null) {
        return Left("No user logged in");
      }
      final documentSnapshot = await firestore.collection('Users').doc(uid).get();
      if (documentSnapshot.exists && documentSnapshot.data() != null) {
        final userModel = CurrentUserModel.fromMap(documentSnapshot.data() as Map<String, dynamic>);
        UserEntity userEntity = userModel.toEntity();
        return Right(userEntity);
      } else {
        
        final user = firebaseAuth.currentUser;
        if (user != null) {
          await firestore.collection('Users').doc(uid).set({
            'uid': uid,
            'email': user.email ?? '',
            'fullName': user.displayName ?? '',
            'createdAt': DateTime.now().toIso8601String(),
          });
          // Fetch again
          final newSnapshot = await firestore.collection('Users').doc(uid).get();
          final userModel = CurrentUserModel.fromMap(newSnapshot.data() as Map<String, dynamic>);
          UserEntity userEntity = userModel.toEntity();
          return Right(userEntity);
        } else {
          return Left("User not found in FirebaseAuth");
        }
      }
    } catch (error) {
      print("Error getting document: $error");
      return Left("Error getting user: $error");
    }
  }
}
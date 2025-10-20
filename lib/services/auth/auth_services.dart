import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


class AuthServices {
    final FirebaseAuth _auth = FirebaseAuth.instance;
    final FirebaseFirestore firestore = FirebaseFirestore.instance;


    Future<UserCredential> signInWithEmailAndPasswword(String email , String password )async{
        try{
            final UserCredential userCredential = await _auth.signInWithEmailAndPassword(
            email: email, 
            password: password
            );

        await firestore.collection("Users").doc(_auth.currentUser!.uid).set({
            "uid" : _auth.currentUser!.uid,
            "email": email
        }
        );
            return userCredential;
        }on FirebaseAuthException catch(e){
            throw Exception(e.message);
        }
    }

    User? getCurrentUser(){
        final currentUser = _auth.currentUser;
        return currentUser;
    }


    Future<UserCredential> signUpWithEmailandPassword(String email , String password)async{
        try{
            final UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
                email: email, 
                password: password
                );
        await firestore.collection("Users").doc(_auth.currentUser!.uid).set({
            "uid" : _auth.currentUser!.uid,
            "email": email
        }
        );
        return userCredential;
        }on FirebaseAuthException catch (e){
            throw Exception(e.message);
        }
    }

    Future<void> signOut()async{
        final signOut = await _auth.signOut();
        return signOut;
    }


}
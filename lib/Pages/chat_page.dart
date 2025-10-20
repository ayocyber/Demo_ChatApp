import 'package:chat_app/components/My_text_field.dart';
import 'package:chat_app/components/chat_bubble.dart';
import 'package:chat_app/services/auth/auth_services.dart';
import 'package:chat_app/services/chat/chat_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  final String receiverID;
  final String receiverEmail;


  ChatPage({super.key, required this.receiverID, required this.receiverEmail});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final AuthServices _authServices = AuthServices();
  final ChatServices _chatServices = ChatServices();

  final TextEditingController _messageController = TextEditingController();

  void sendMessage() async {
    if (_messageController.text.isNotEmpty) {
      await _chatServices.sendMessage(
        widget.receiverID,
        _messageController.text.trim(),
      );

      _messageController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.receiverEmail)),
      body: Column(
        children: [
          Expanded(child: _buildMessageList()),

          _buildInputBox(),
        ],
      ),
    );
  }

  Widget _buildMessageList() {
    return StreamBuilder(
      stream: _chatServices.getMessages(
        _authServices.getCurrentUser()!.uid,
        widget.receiverID,
      ),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Text("An Error Has Occured ");
        }
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Text("Loading....");
        }

        return ListView(
          children: snapshot.data!.docs
              .map((docs) => _buildMessageListItem(docs))
              .toList(),
        );
      },
    );
  }

  Widget _buildMessageListItem(DocumentSnapshot docs) {
    Map<String, dynamic> data = docs.data() as Map<String, dynamic>;

    bool isCurrentUser =
        data["senderID"] == _authServices.getCurrentUser()!.uid;

    var alignment = isCurrentUser
        ? Alignment.centerRight
        : Alignment.centerLeft;
    return Container(
      alignment: alignment, 
      child: ChatBubble(
        isCurrentUser: isCurrentUser,
        message: data["message"],
      )
    );
  }

  Widget _buildInputBox() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 50),
      child: Row(
        children: [
          Expanded(
            child: MyTextField(
              controller: _messageController,
              text: "Enter a message",
              obscureText: false,
            ),
          ),

          Container(
            decoration: BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle
            ),
            margin: EdgeInsets.only(right: 25),
            child: IconButton(
              onPressed: sendMessage,
              icon: Icon(Icons.arrow_upward, color: Colors.white,),
            ),
          ),
        ],
      ),
    );
  }
}

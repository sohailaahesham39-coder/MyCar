import 'package:flutter/material.dart';
import 'package:flutter_chat_ui/flutter_chat_ui.dart';
import 'package:flutter_chat_types/flutter_chat_types.dart' as types;
import 'dart:math';
import 'package:url_launcher/url_launcher.dart';

class AIChatScreen extends StatefulWidget {
  @override
  _AIChatScreenState createState() => _AIChatScreenState();
}

class _AIChatScreenState extends State<AIChatScreen> {
  final List<types.Message> _messages = [];
  final types.User _user = const types.User(id: 'user', firstName: 'You');
  final types.User _ai = const types.User(id: 'ai', firstName: 'AI Assistant');

  void _handleSendPressed(types.PartialText message) {
    final textMessage = types.TextMessage(
      author: _user,
      createdAt: DateTime.now().millisecondsSinceEpoch,
      id: Random().nextInt(99999).toString(),
      text: message.text,
    );

    setState(() {
      _messages.insert(0, textMessage);
    });

    _generateAIResponse(message.text);
  }

  void _generateAIResponse(String userMessage) {
    String aiResponse = _getAIResponse(userMessage);

    Future.delayed(const Duration(seconds: 1), () {
      final aiMessage = types.TextMessage(
        author: _ai,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        id: Random().nextInt(99999).toString(),
        text: aiResponse,
      );

      setState(() {
        _messages.insert(0, aiMessage);
      });
    });
  }

  String _getAIResponse(String userMessage) {
    final responses = {
      "What is the issue?": "Can you describe the problem in more detail?",
      "My car won't start": "Check the battery and fuel levels. If needed, visit a mechanic: https://www.google.com/maps/search/car+repair+near+me",
      "There's a strange noise": "It could be a loose part. Check with a mechanic: https://www.google.com/maps/search/car+repair+near+me",
      "The engine is overheating": "Check the coolant and radiator. Get help here: https://www.google.com/maps/search/car+service+near+me",
      "The brakes are making a squealing noise": "Might be worn brake pads. Visit a specialist: https://www.google.com/maps/search/brake+repair+near+me",
      "The check engine light is on": "Get a diagnostic scan: https://www.google.com/maps/search/car+diagnostic+near+me",
      "The tires are losing pressure quickly": "Check for leaks or visit a tire shop: https://www.google.com/maps/search/tire+repair+near+me",
      "The car is vibrating at high speeds": "Could be wheel alignment issues: https://www.google.com/maps/search/wheel+alignment+near+me",
      "The headlights are dim": "Replace bulbs or check battery: https://www.google.com/maps/search/headlight+repair+near+me",
      "There's a burning smell inside the car": "Could be an electrical issue. Get it checked: https://www.google.com/maps/search/auto+service+near+me"
    };

    return responses[userMessage] ?? "I'm not sure. Can you provide more details? Find help nearby: https://www.google.com/maps/search/car+repair+near+me";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Car Service Assistant"),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage("assets/Degradado1.jpg"),
              fit: BoxFit.cover,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/chat_background.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Chat(
          messages: _messages,
          onSendPressed: _handleSendPressed,
          user: _user,
          theme: DefaultChatTheme(
            primaryColor: Color(0xFF6A1B9A),
            secondaryColor: Color(0xFF512DA8),
            backgroundColor: Colors.transparent,
            inputBackgroundColor: Color(0xFF1E1E2C),
            inputTextColor: Colors.white,
            receivedMessageBodyTextStyle: TextStyle(color: Colors.white),
            sentMessageBodyTextStyle: TextStyle(color: Colors.white),
            inputTextCursorColor: Colors.white,
            userAvatarNameColors: [Colors.purple, Colors.deepPurple],
          ),
        ),
      ),
    );
  }
}

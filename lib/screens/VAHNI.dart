import 'package:flutter/material.dart';
import 'package:vasu/widgets/bottom_nav.dart';


class VahniChatScreen extends StatefulWidget {
  const VahniChatScreen({super.key});

  @override
  State<VahniChatScreen> createState() => _VahniChatScreenState();
}

class _VahniChatScreenState extends State<VahniChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  
  
  final List<Map<String, dynamic>> _messages = [
    {"text": "Hello Alex! I am VAHNI, your AI study partner. How can I help you today?", "isMe": false},
    {"text": "Can you explain the laws of motion?", "isMe": true},
    {"text": "Newton's First Law states that an object will remain at rest or in uniform motion unless acted upon by an external force.", "isMe": false},
  ];

  @override
  Widget build(BuildContext context) {
    const Color primaryRed = Color(0xff7A1E1E);
    const Color bgColor = Color(0xffFAF6F0);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        centerTitle: true,
        title: Column(
          children: [
            const Text("VAHNI", style: TextStyle(color: primaryRed, fontWeight: FontWeight.bold)),
            Text("AI Study Assistant", style: TextStyle(color: primaryRed.withOpacity(0.6), fontSize: 12)),
          ],
        ),
      ),
      body: Column(
        children: [
         
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return _buildChatBubble(msg['text'], msg['isMe'], primaryRed);
              },
            ),
          ),

          
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: TextField(
                        controller: _messageController,
                        decoration: const InputDecoration(
                          hintText: "Ask VAHNI anything...",
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  CircleAvatar(
                    backgroundColor: primaryRed,
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white, size: 20),
                      onPressed: () {
                       
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  Widget _buildChatBubble(String text, bool isMe, Color primaryColor) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.all(15),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isMe ? primaryColor : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(20),
            topRight: const Radius.circular(20),
            bottomLeft: Radius.circular(isMe ? 20 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 20),
          ),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 5)],
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isMe ? Colors.white : Colors.black87,
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
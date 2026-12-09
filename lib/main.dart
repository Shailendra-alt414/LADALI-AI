import 'package:flutter/material.dart';

void main() {
  runApp(const LadaliApp());
}

class LadaliApp extends StatelessWidget {
  const LadaliApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const LockScreen(),
    );
  }
}

class LockScreen extends StatefulWidget {
  const LockScreen({super.key});
  @override
  State<LockScreen> createState() => _LockState();
}

class _LockState extends State<LockScreen> {
  String pin = "";
  void press(String d) {
    setState(() {
      pin = pin + d;
      if (pin == "1234") {
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => const HomeScreen()));
      }
      if (pin.length >= 4 && pin != "1234") {
        pin = "";
      }
    });
  }

  Widget numButton(String d) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        onPressed: () => press(d),
        child: Text(d, style: const TextStyle(fontSize: 20)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0A1E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("👩", style: TextStyle(fontSize: 80)),
            const Text("Ladali AI", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
            const Text("PIN 1234 dalo", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            Text("*" * pin.length, style: const TextStyle(fontSize: 24, color: Colors.white)),
            const SizedBox(height: 20),
            Wrap(
              alignment: WrapAlignment.center,
              children: [
                numButton("1"),
                numButton("2"),
                numButton("3"),
                numButton("4"),
                numButton("5"),
                numButton("6"),
                numButton("7"),
                numButton("8"),
                numButton("9"),
                numButton("0"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeState();
}

class _HomeState extends State<HomeScreen> {
  List<String> chats = ["Hi! Main Ladali hoon, tumhari AI dost. Bolo aaj kya karein?"];
  TextEditingController ctrl = TextEditingController();

  void send() {
    String t = ctrl.text.trim();
    if (t.isEmpty) return;
    setState(() {
      chats.add("Tum: " + t);
      chats.add("Ladali: Samajh gayi, tumne bola '" + t + "'. Main yaad rakhungi.");
      ctrl.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Ladali AI - Online"), backgroundColor: Colors.purple),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(20)),
            child: const Row(
              children: [
                Text("👩", style: TextStyle(fontSize: 50)),
                SizedBox(width: 10),
                Expanded(child: Text("Tumhari Dost\nAaj paani piya? Thoda break le lo.", style: TextStyle(color: Colors.white))),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: chats.length,
              itemBuilder: (context, i) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)),
                  child: Text(chats[i], style: const TextStyle(color: Colors.white)),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: "Ladali se baat karo..."))),
                IconButton(icon: const Icon(Icons.send), onPressed: send),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

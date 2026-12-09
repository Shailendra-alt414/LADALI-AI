import 'package:flutter/material.dart';
void main() => runApp(LadaliApp());
class LadaliApp extends StatelessWidget {
  @override Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: LockScreen());
  }
}
class LockScreen extends StatefulWidget { @override _LockState createState() => _LockState(); }
class _LockState extends State<LockScreen> {
  String pin = "";
  @override Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Color(0xFF0F0A1E), body: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text("👩", style: TextStyle(fontSize: 80)),
      Text("Ladali AI", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
      Text("PIN 1234 dalo", style: TextStyle(color: Colors.grey)),
      SizedBox(height: 20), Text("*" * pin.length, style: TextStyle(fontSize: 24, color: Colors.white)),
      Wrap(spacing: 10, children: List.generate(9, (i) => _btn("${i+1}"))),
      _btn("0"),
    ]))));
  }
  Widget _btn(String d) => ElevatedButton(onPressed: () {
    setState(() => pin += d);
    if (pin == "1234") Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeScreen()));
    if (pin.length >= 4 && pin != "1234") setState(() => pin = "");
  }, child: Text(d));
}
class HomeScreen extends StatefulWidget { @override _HomeState createState() => _HomeState(); }
class _HomeState extends State<HomeScreen> {
  List<String> chats = ["Hi! Main Ladali hoon, tumhari AI dost. Bolo aaj kya karein?"];
  TextEditingController ctrl = TextEditingController();
  void send(String t) {
    if (t.isEmpty) return;
    setState(() { chats.add("Tum: " + t); chats.add("Ladali: Samajh gayi, tumne bola '" + t + "'. Main yaad rakhungi."); });
    ctrl.clear();
  }
  @override Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Ladali AI - Online"), backgroundColor: Colors.purple), body: Column(children: [
      Container(margin: EdgeInsets.all(12), padding: EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.purple, borderRadius: BorderRadius.circular(20)), child: Row(children: [Text("👩", style: TextStyle(fontSize: 50)), SizedBox(width: 10), Expanded(child: Text("Tumhari Dost\nAaj paani piya? Thoda break le lo.", style: TextStyle(color: Colors.white)))])),
      Expanded(child: ListView.builder(padding: EdgeInsets.all(12), itemCount: chats.length, itemBuilder: (_, i) => Container(margin: EdgeInsets.only(bottom: 8), padding: EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(12)), child: Text(chats[i], style: TextStyle(color: Colors.white))))),
      Row(children: [Expanded(child: TextField(controller: ctrl, decoration: InputDecoration(hintText: "Ladali se baat karo..."))), IconButton(icon: Icon(Icons.send), onPressed: () => send(ctrl.text))]),
    ]));
  }
}

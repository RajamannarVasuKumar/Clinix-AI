import 'package:flutter/material.dart';

void main() => runApp(const ClinixApp());

class ClinixApp extends StatelessWidget {
  const ClinixApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clinix-AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F0F0F), // ChatGPT Black
        primaryColor: const Color(0xFF10A37F),
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatMessage {
  final String text; final bool isUser; final String type; // text, hospital, report
  ChatMessage({required this.text, required this.isUser, this.type = 'text'});
}

class Hospital {
  final String name; final String place; final String fee; final String phone; final String email;
  Hospital({required this.name, required this.place, required this.fee, required this.phone, required this.email});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _msgC = TextEditingController();
  List<ChatMessage> chats = [
    ChatMessage(text: 'Hello, I am Clinix-AI 🩺\nYour Personal Health Assistant.\n\nAsk anything about health, upload Reports / X-Rays, check Medicines, or find Hospitals near you.', isUser: false),
  ];

  final List<Hospital> hospitals = [
    Hospital(name: 'KIMS Hospital', place: 'Ongole • 2.5 km', fee: 'OP Fee: ₹200', phone: '08592-123456', email: 'op@kimsongole.com'),
    Hospital(name: 'Ramesh Hospitals', place: 'Ongole • 4 km', fee: 'OP Fee: ₹300', phone: '08592-654321', email: 'appointments@ramesh.com'),
    Hospital(name: 'Govt. Hospital, Podile', place: 'Podile • 0.8 km', fee: 'OP Fee: Free', phone: '08592-000000', email: 'podile.govt@ap.gov.in'),
  ];

  void _send(String input) {
    if (input.trim().isEmpty) return;
    setState(() => chats.add(ChatMessage(text: input, isUser: true)));
    String s = input.toLowerCase();
    String reply = '';

    if (s.contains('hospital') || s.contains('op') || s.contains('doctor')) {
      reply = 'Here are affordable & best hospitals near you (Podile / Ongole). Tap BOOK OP to book directly through Clinix-AI.';
      setState(() => chats.add(ChatMessage(text: reply, isUser: false, type: 'hospital')));
    } else if (s.contains('paracetamol') || s.contains('medicine') || s.contains('tablet')) {
      reply = '💊 Paracetamol (Dolo 650)\n\nUse: Fever & Body Pain\nDose: 1 tablet after food, max 3 per day\nSide Effects: Rare - Nausea if taken empty stomach\n\n⚠️ This is info only, not a prescription. Consult doctor.';
      setState(() => chats.add(ChatMessage(text: reply, isUser: false)));
    } else if (s.contains('fever')) {
      reply = '🤒 Fever - What happens in body?\n\n[Diagram: Body Temp ↑ → Immune System Active]\n\n• Take rest, drink plenty of water\n• Monitor temp every 4 hours\n• If > 102°F for 3 days, Book OP below.';
      setState(() => chats.add(ChatMessage(text: reply, isUser: false)));
    } else if (s.contains('report') || s.contains('x-ray') || s.contains('xray')) {
      reply = '📄 Upload your Report / X-Ray using the + button below.\nI will explain it in simple Telugu + English.';
      setState(() => chats.add(ChatMessage(text: reply, isUser: false)));
    } else {
      reply = 'Got it: "$input"\n\nGeneral Guidance:\n• Take rest, stay hydrated\n• If symptoms increase, Book OP in Hospitals.\n\nAsk me about Fever, Medicine, Report, or Hospitals.';
      setState(() => chats.add(ChatMessage(text: reply, isUser: false)));
    }
    _msgC.clear();
  }

  void _bookOP(Hospital h) {
    showModalBottomSheet(context: context, backgroundColor: const Color(0xFF1E1E1E), shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))), builder: (ctx) => Padding(padding: const EdgeInsets.all(20), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Book OP - ${h.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      const SizedBox(height: 6),
      Text('${h.place} • ${h.fee}', style: const TextStyle(color: Colors.grey)),
      const SizedBox(height: 16),
      ListTile(leading: const Icon(Icons.call, color: Colors.green), title: const Text('Call Hospital', style: TextStyle(color: Colors.white)), subtitle: Text(h.phone, style: const TextStyle(color: Colors.grey)), onTap: () {}),
      ListTile(leading: const Icon(Icons.message, color: Colors.green), title: const Text('WhatsApp / SMS via Clinix-AI', style: TextStyle(color: Colors.white)), subtitle: const Text('Auto message: "Hello, I want to book OP for tomorrow 10 AM..."', style: TextStyle(color: Colors.grey)), onTap: () {}),
      ListTile(leading: const Icon(Icons.email, color: Colors.blue), title: const Text('Email Hospital', style: TextStyle(color: Colors.white)), subtitle: Text(h.email, style: const TextStyle(color: Colors.grey)), onTap: () {}),
      const SizedBox(height: 10),
      SizedBox(width: double.infinity, child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10A37F)), onPressed: () { Navigator.pop(ctx); setState(() => chats.add(ChatMessage(text: '✅ OP Request Sent to ${h.name} via Clinix-AI.\nHospital will confirm via Call / SMS. You can stay at home.', isUser: false))); }, child: const Text('Confirm OP Booking', style: TextStyle(color: Colors.white)))),
    ])));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFF0F0F0F), title: const Row(children: [CircleAvatar(backgroundColor: Color(0xFF10A37F), child: Text('C', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))), SizedBox(width: 10), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Clinix-AI', style: TextStyle(fontWeight: FontWeight.bold)), Text('Health Assistant • Online', style: TextStyle(fontSize: 11, color: Colors.green))])])),
      body: Column(children: [
        Expanded(child: ListView.builder(padding: const EdgeInsets.all(12), itemCount: chats.length, itemBuilder: (context, i) {
          final c = chats[i];
          if (c.type == 'hospital') {
            return Column(children: [ _bubble(c), ...hospitals.map((h) => Card(color: const Color(0xFF1E1E1E), child: ListTile(title: Text(h.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), subtitle: Text('${h.place}\n${h.fee}', style: const TextStyle(color: Colors.grey)), isThreeLine: true, trailing: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10A37F)), onPressed: () => _bookOP(h), child: const Text('Book OP', style: TextStyle(color: Colors.white))))))]);
          }
          return _bubble(c);
        })),
        // Quick Buttons
        SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), child: Row(children: [ _chip('🏥 Nearby Hospitals', 'Show hospitals near me'), _chip('📄 Upload Report', 'I want to upload report'), _chip('💊 Medicine Info', 'Paracetamol info'), _chip('🤒 Fever', 'I have fever')])),
        Padding(padding: const EdgeInsets.all(12), child: Row(children: [
          IconButton(onPressed: () => _send('I want to upload report'), icon: const Icon(Icons.add), style: IconButton.styleFrom(backgroundColor: const Color(0xFF1E1E1E), foregroundColor: Colors.white)),
          const SizedBox(width: 8),
          Expanded(child: TextField(controller: _msgC, style: const TextStyle(color: Colors.white), decoration: InputDecoration(hintText: 'Ask anything about health...', hintStyle: const TextStyle(color: Colors.grey), filled: true, fillColor: const Color(0xFF1E1E1E), border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none)))),
          const SizedBox(width: 8),
          IconButton(onPressed: () => _send(_msgC.text), icon: const Icon(Icons.send), style: IconButton.styleFrom(backgroundColor: const Color(0xFF10A37F), foregroundColor: Colors.white)),
        ])),
      ]),
    );
  }

  Widget _bubble(ChatMessage c) {
    return Align(alignment: c.isUser ? Alignment.centerRight : Alignment.centerLeft, child: Container(margin: const EdgeInsets.symmetric(vertical: 6), padding: const EdgeInsets.all(14), constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.85), decoration: BoxDecoration(color: c.isUser ? const Color(0xFF10A37F) : const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(16)), child: Text(c.text, style: const TextStyle(color: Colors.white, fontSize: 15))));
  }

  Widget _chip(String label, String sendText) {
    return Padding(padding: const EdgeInsets.only(right: 8), child: ActionChip(label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)), backgroundColor: const Color(0xFF1E1E1E), onPressed: () => _send(sendText)));
  }
}

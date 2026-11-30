import 'package:flutter/material.dart';

void main() => runApp(const ClinixApp());

class Patient {
  final String name; final int age; final String phone; final String symptom; final String date;
  Patient({required this.name, required this.age, required this.phone, required this.symptom, required this.date});
}

class Appointment {
  final String patientName; final String doctor; final String date; final String time;
  Appointment({required this.patientName, required this.doctor, required this.date, required this.time});
}

class ClinixApp extends StatelessWidget {
  const ClinixApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clinix-AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0;
  final List<Patient> patients = [
    Patient(name: 'Ramesh Kumar', age: 34, phone: '9876543210', symptom: 'Fever, Headache', date: '01 Dec 2026'),
    Patient(name: 'Sita Devi', age: 45, phone: '9123456780', symptom: 'Cough, Cold', date: '01 Dec 2026'),
  ];
  final List<Appointment> appointments = [
    Appointment(patientName: 'Ramesh Kumar', doctor: 'Dr. Vasu Kumar', date: '02 Dec 2026', time: '10:30 AM'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('🩺 Clinix-AI', style: TextStyle(fontWeight: FontWeight.bold)), centerTitle: true, backgroundColor: const Color(0xFF0A6CFF), foregroundColor: Colors.white),
      body: _index == 0 ? _buildDashboard() : _index == 1 ? _buildPatients() : _index == 2 ? _buildAppointments() : _buildAI(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        selectedItemColor: const Color(0xFF0A6CFF),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Patients'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today), label: 'Appointments'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: 'AI Assistant'),
        ],
      ),
      floatingActionButton: _index == 1 ? FloatingActionButton(onPressed: _addPatientDialog, backgroundColor: const Color(0xFF0A6CFF), child: const Icon(Icons.add, color: Colors.white)) : null,
    );
  }

  Widget _buildDashboard() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFF0A6CFF), borderRadius: BorderRadius.circular(16)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Welcome, Dr. Vasu Kumar', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)), SizedBox(height: 6), Text('Your Voice-First Health Companion\nNot Just Another Healthcare System', style: TextStyle(color: Colors.white70))])),
        const SizedBox(height: 16),
        Row(children: [Expanded(child: _statCard('Patients', '${patients.length}', Icons.people, Colors.blue)), const SizedBox(width: 12), Expanded(child: _statCard('Appointments', '${appointments.length}', Icons.calendar_today, Colors.green))]),
        const SizedBox(height: 12),
        Row(children: [Expanded(child: _statCard('Today', '2', Icons.today, Colors.orange)), const SizedBox(width: 12), Expanded(child: _statCard('AI Chats', '12', Icons.smart_toy, Colors.purple))]),
        const SizedBox(height: 20),
        const Text("Today's Appointments", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...appointments.map((a) => Card(child: ListTile(leading: const CircleAvatar(child: Icon(Icons.person)), title: Text(a.patientName), subtitle: Text('${a.date} • ${a.time}'), trailing: Text(a.doctor, style: const TextStyle(fontSize: 11))))),
      ]),
    );
  }

  Widget _statCard(String title, String value, IconData icon, Color color) {
    return Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Icon(icon, color: color), const SizedBox(height: 8), Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), Text(title, style: const TextStyle(color: Colors.grey))]));
  }

  Widget _buildPatients() {
    return ListView.builder(padding: const EdgeInsets.all(12), itemCount: patients.length, itemBuilder: (context, i) {
      final p = patients[i];
      return Card(child: ListTile(leading: CircleAvatar(child: Text(p.name[0])), title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text('Age: ${p.age} • ${p.phone}\nSymptom: ${p.symptom}'), isThreeLine: true, trailing: Text(p.date, style: const TextStyle(fontSize: 11))));
    });
  }

  void _addPatientDialog() {
    final nameC = TextEditingController(); final ageC = TextEditingController(); final phoneC = TextEditingController(); final symC = TextEditingController();
    showDialog(context: context, builder: (ctx) => AlertDialog(title: const Text('New Patient Registration'), content: SingleChildScrollView(child: Column(children: [TextField(controller: nameC, decoration: const InputDecoration(labelText: 'Full Name')), TextField(controller: ageC, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Age')), TextField(controller: phoneC, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: 'Phone')), TextField(controller: symC, decoration: const InputDecoration(labelText: 'Symptoms'))])), actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')), ElevatedButton(onPressed: () { if (nameC.text.isEmpty) return; setState(() => patients.add(Patient(name: nameC.text, age: int.tryParse(ageC.text) ?? 0, phone: phoneC.text, symptom: symC.text, date: '01 Dec 2026'))); Navigator.pop(ctx); }, child: const Text('Save Patient'))]));
  }

  Widget _buildAppointments() {
    return ListView.builder(padding: const EdgeInsets.all(12), itemCount: appointments.length, itemBuilder: (context, i) {
      final a = appointments[i];
      return Card(color: const Color(0xFFEAF2FF), child: ListTile(leading: const Icon(Icons.calendar_today, color: Color(0xFF0A6CFF)), title: Text(a.patientName, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text('${a.doctor}\n${a.date} at ${a.time}'), isThreeLine: true, trailing: Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(20)), child: const Text('Confirmed', style: TextStyle(color: Colors.white, fontSize: 11)))));
    });
  }

  Widget _buildAI() {
    final msgC = TextEditingController();
    String result = 'Hello, I am Clinix-AI Assistant.\nTell me your symptoms - I will guide you.';
    return StatefulBuilder(builder: (context, setState2) => Padding(padding: const EdgeInsets.all(16), child: Column(children: [Expanded(child: Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFEAF2FF), borderRadius: BorderRadius.circular(16)), child: SingleChildScrollView(child: Text(result, style: const TextStyle(fontSize: 16))))), const SizedBox(height: 12), Row(children: [Expanded(child: TextField(controller: msgC, decoration: const InputDecoration(hintText: 'Eg: Fever, Headache...', border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(30)))))), const SizedBox(width: 8), IconButton(onPressed: () { final s = msgC.text.toLowerCase(); String ai = ''; if (s.contains('fever')) ai = 'For Fever:\n• Take rest, drink plenty of water\n• Monitor temperature every 4 hours\n• If fever > 3 days or >102°F, consult doctor immediately.\n\nThis is guidance only, not a diagnosis.'; else if (s.contains('headache')) ai = 'For Headache:\n• Take rest in dark room, drink water\n• Avoid mobile / screen for 1 hour\n• If severe / with vomiting, consult doctor.'; else if (s.contains('cough')) ai = 'For Cough:\n• Drink warm water, avoid cold items\n• If cough > 5 days or with blood, consult doctor.'; else if (s.isEmpty) ai = 'Please enter your symptom.'; else ai = 'Symptom noted: ${msgC.text}\n\nGeneral Guidance:\n• Take rest, stay hydrated\n• Monitor symptoms\n• Consult your doctor for proper diagnosis.\n\nClinix-AI - Because healthcare should feel human.'; setState2(() => result = ai); }, icon: const Icon(Icons.send), style: IconButton.styleFrom(backgroundColor: const Color(0xFF0A6CFF), foregroundColor: Colors.white)), IconButton(onPressed: () {}, icon: const Icon(Icons.mic), style: IconButton.styleFrom(backgroundColor: Colors.orange, foregroundColor: Colors.white))]), const SizedBox(height: 8), const Text('Clinix-AI by Rajamannar Vasu Kumar • Healthcare should feel human.', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.grey))])));
  }
}

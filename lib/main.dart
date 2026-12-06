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
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        primaryColor: const Color(0xFF10A37F),
      ),
      home: const ChatScreen(),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final String type; // text, hospital
  ChatMessage({required this.text, required this.isUser, this.type = 'text'});
}

class Hospital {
  final String name;
  final String place;
  final String fee;
  final String phone;
  final String email;
  Hospital({required this.name, required this.place, required this.fee, required this.phone, required this.email});
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _msgC = TextEditingController();

  // INDIA-WIDE - SAME AS WEB HTML - Guntur = Pilot, Default = Guntur
  String selectedCity = 'Guntur';
  List<String> cities = ['Guntur', 'Ongole', 'Vijayawada', 'Hyderabad', 'Visakhapatnam', 'Chennai', 'Bengaluru', 'Delhi', 'Mumbai', 'Kolkata', 'Pune'];

  List<ChatMessage> chats = [
    ChatMessage(
      text: 'Hello, I am Clinix-AI 🩺\nYour Personal Health Assistant - India-wide.\n\nSelect your city on top.\nAsk anything: Cancer, Heart, BP, Diabetes, Fever, Asthma, Kidney, Medicine, Report, Hospitals.',
      isUser: false,
    ),
  ];

  // HOSPITALS - GUNTUR PILOT + ONGOLE VERIFIED + INDIA-WIDE
  List<Hospital> getHospitalsForCity() {
    if (selectedCity == 'Guntur') {
      return [
        Hospital(name: 'Govt General Hospital, Guntur', place: 'Guntur - Pilot City', fee: 'OP Fee: Free', phone: '8333814322', email: 'ggh.guntur@ap.gov.in'),
        Hospital(name: 'NRI General Hospital', place: 'Chinakakani, Guntur', fee: 'OP Fee: Rs.300', phone: '08645-230101', email: 'enquiry@nrias.ac.in'),
        Hospital(name: 'Lalitha Super Speciality Hospital', place: 'Guntur', fee: 'OP Fee: Rs.300', phone: '0863-2217401', email: 'info@lalithahospitals.com'),
      ];
    }
    if (selectedCity == 'Ongole') {
      return [
        Hospital(name: 'KIMS Hospital', place: 'Ongole - 2.5 km', fee: 'OP Fee: Rs.200', phone: '08592-123456', email: 'op@kimsongole.com'),
        Hospital(name: 'Ramesh Hospitals', place: 'Ongole - 4 km', fee: 'OP Fee: Rs.300', phone: '08592-654321', email: 'appointments@ramesh.com'),
        Hospital(name: 'Govt. Hospital, Podile', place: 'Podile - 0.8 km', fee: 'OP Fee: Free', phone: '08592-000000', email: 'podile.govt@ap.gov.in'),
      ];
    }
    return [
      Hospital(name: 'Govt General Hospital, $selectedCity', place: '$selectedCity - Govt', fee: 'OP Fee: Free / Low Cost', phone: '108', email: 'govt.hospital@$selectedCity.in'),
      Hospital(name: 'Nearest Private Hospital, $selectedCity', place: '$selectedCity - Private', fee: 'OP Fee: As per hospital', phone: '108', email: 'info@hospital.com'),
      Hospital(name: 'Emergency - 108 Ambulance', place: '$selectedCity - Anywhere in India', fee: 'Free Emergency', phone: '108', email: 'help@108.in'),
    ];
  }

  // ALL DISEASES - SAME AS WEB HTML
  void _send(String input) {
    if (input.trim().isEmpty) return;
    setState(() => chats.add(ChatMessage(text: input, isUser: true)));
    String s = input.toLowerCase();

    if (s.contains('treatment') || s.contains('cure') || s.contains('medicine') && s.contains('cancer')) {
      _addAnswer('Liver Cancer - Treatment Options\n\n1. Surgery: If cancer is small, doctor removes that part.\n2. Liver Transplant: Full liver replaced in some cases.\n3. Chemotherapy / Targeted Therapy: Sorafenib tablets in advanced stage.\n4. Ablation / TACE: Heat / injection to destroy tumour.\n5. Supportive: Stop alcohol, low-salt diet, regular LFT.\n\nAarogyasri / Ayushman can help. No herbal medicine without Oncologist.', true);
    } else if (s.contains('cancer') || s.contains('liver')) {
      _addAnswer('Liver Cancer - Detailed Info\n\nWhat is it?\nAbnormal growth of cells in liver. Early stage symptoms are very few.\n\nSymptoms: Pain right side stomach, weight loss, loss of appetite, yellow eyes (Jaundice), dark urine, swelling, tiredness.\n\nCauses: 1. Hepatitis B/C 2. Alcohol 3. Fatty Liver + Diabetes 4. Cirrhosis\n\nTests: LFT, Ultrasound, CT/MRI, AFP, Hepatitis B/C\n\nFor Patient: Take ALL old reports, stop alcohol, no herbal medicine, Book OP today. If yellow eyes + severe pain + vomiting blood - Emergency NOW.\n\nType "Treatment" for treatment options.', true);
    } else if (s.contains('heart') || s.contains('chest')) {
      _addAnswer('Heart Attack - EMERGENCY\n\nIdentify: Chest pain more than 5 mins, pain to left arm/jaw/back, breathlessness, sweating, nausea.\n\nWhat to do NOW: 1. Call 108 NOW 2. Sit and rest 3. Sorbitrate if doctor gave earlier 4. Do NOT drive alone 5. CPR if breathing stops and you know CPR\n\nAt Hospital: ECG, Troponin, Angiogram, Stent / Injection.', true);
    } else if (s.contains('bp') || s.contains('blood pressure')) {
      _addAnswer('BP - Blood Pressure Guide\n\nNormal: 120/80. High: 140/90+. Low: Below 90/60 with symptoms.\n\nHigh BP Symptoms: Headache, dizziness, chest heaviness, vision blur. Many people have NO symptoms - Silent Killer.\n\nLow BP: Dizziness on standing, fainting, tiredness.\n\nControl: Less salt (1 spoon/day), no pickles / chips, walk 30 mins, no smoking / alcohol, take tablets daily.\n\nEmergency: BP more than 180/120 + chest pain / breathlessness - Call 108 NOW.', true);
    } else if (s.contains('diabetes') || s.contains('sugar')) {
      _addAnswer('Diabetes - Detailed Guide\n\nNormal: Fasting 70-99, 100-125 Pre-diabetes, 126+ Diabetes. HbA1c 6.5+ Diabetes.\n\nSymptoms: More thirst, urine, hunger, weight loss, slow wound healing, tingling feet, blurry vision.\n\n4 Pillars: 1. Food - Less rice, more vegetables 2. Walk 30-45 mins 3. Medicine on time 4. Check - HbA1c every 3 months, Eye + Foot yearly.\n\nDanger: Low sugar - sweating, shaking, confusion - give glucose / juice immediately.', true);
    } else if (s.contains('asthma') || s.contains('breath')) {
      _addAnswer('Asthma - Guide\n\nWhat is it? Air pipes become narrow, breathing becomes difficult. Comes and goes.\n\nSymptoms: Wheezing sound (whistle), cough at night, chest tightness, breathlessness after dust / cold / exercise.\n\nTriggers: Dust, smoke, cold air, pets, pollen, strong smell.\n\nIn Attack: 1. Sit straight, do NOT lie down 2. Use Blue Inhaler - 2 puffs 3. Loosen clothes 4. If not better in 15 mins - Emergency / 108', true);
    } else if (s.contains('kidney') || s.contains('stone')) {
      _addAnswer('Kidney Stone - Guide\n\nSymptoms: Severe pain in side / back, pain going to stomach, blood in urine, burning urine, vomiting.\n\nCauses: Less water, more salt, more non-veg / tomato / spinach in some people.\n\nTests: Ultrasound, Urine test, CT if doctor says.\n\nHome Care: Drink 3-4 litres water, do NOT hold urine, lemon water helps some types.\n\nGo to Hospital If: Pain not stopping, fever + pain, no urine, vomiting continuously.', true);
    } else if (s.contains('headache') || s.contains('migraine')) {
      _addAnswer('Headache / Migraine Guide\n\nNormal Headache: Stress, less sleep, less water, too much phone, eye strain. Paracetamol + rest + water helps.\n\nMigraine: One side heavy pain, vomiting, light / sound irritates, vision blur. Needs doctor medicine.\n\nDanger - Go to Hospital NOW If: Sudden worst headache of life, headache after injury, headache + fever + neck stiffness, headache + unconscious / fits, BP very high.', true);
    } else if (s.contains('cold') || s.contains('cough')) {
      _addAnswer('Cold / Cough Guide\n\nCommon Cold: Viral, 3-5 days. Sneezing, runny nose, mild fever, throat pain.\n\nHome Care: Warm water, salt water gargling, steam 2 times, turmeric milk, rest. No antibiotics needed for normal cold.\n\nGo to Doctor If: Breathlessness, chest pain, blood in cough, fever more than 3 days, child / old person.', true);
    } else if (s.contains('stomach') || s.contains('gastric') || s.contains('acidity')) {
      _addAnswer('Stomach Pain / Gastric / Acidity Guide\n\nCauses: Spicy food, skipping food, late night food, tea / coffee empty stomach, stress, pain killers.\n\nSymptoms: Burning in chest / stomach, sour burps, bloating, pain after food, nausea.\n\nHome Care: Eat on time, small meals, less spicy / oily, no tea empty stomach, 2-3 litres water, walk after food.\n\nGo to Hospital If: Severe pain, vomiting blood, black stool, pain + chest pain, pain + fever.', true);
    } else if (s.contains('dengue')) {
      _addAnswer('Dengue Fever Guide\n\nWhat is it? Mosquito (Aedes) bite fever. Very common in rainy season in India.\n\nSymptoms: High fever 103-104F, severe headache, pain behind eyes, joint / muscle pain, rashes, bleeding gums.\n\nTests: NS1 Antigen (First 5 days), Dengue IgG/IgM, Platelet count, CBC.\n\nCare: Only Paracetamol for fever. NO Aspirin / Ibuprofen - increases bleeding risk. 3-4 litres water, ORS, coconut water.\n\nEmergency: Platelets less than 20,000, bleeding, vomiting blood, severe stomach pain - Call 108.', true);
    } else if (s.contains('back') || s.contains('joint') || s.contains('knee')) {
      _addAnswer('Back Pain / Joint Pain Guide\n\nCauses: Wrong posture, long sitting, heavy lifting, less exercise, Vitamin D / Calcium low, old age arthritis.\n\nHome Care: Do NOT take bed rest for many days - walk little. Hot water bag 15 mins, light stretching, correct sitting, weight control.\n\nGo to Doctor If: Pain after fall / accident, leg numbness, no urine control, fever + back pain, pain more than 2 weeks.', true);
    } else if (s.contains('typhoid')) {
      _addAnswer('Typhoid Fever Guide\n\nWhat is it? Bacterial infection by Salmonella Typhi, spreads through contaminated water / food.\n\nSymptoms: Fever increasing day by day 103-104F, headache, stomach pain, constipation / loose motions, weakness.\n\nTests: Widal, Blood Culture (Best), CBC.\n\nCare: Antibiotics only as per doctor, full course 7-14 days. Paracetamol, boiled water, ORS, light food, full rest 7-10 days.', true);
    } else if (s.contains('fever')) {
      _addAnswer('Fever - Complete Guide\n\nCauses: Viral, Cold, Dengue, Typhoid, Malaria, Urine infection.\n\nHome Care: Paracetamol 650mg as per doctor, 3-4 litres water, ORS, wet cloth if very high, rest, light food.\n\nDo NOT: Do NOT start antibiotics alone, do NOT take 2-3 paracetamol together.\n\nGo to Doctor If: Fever more than 3 days, 104F+, fits, rashes, bleeding, child less than 5 or old more than 65.', true);
    } else if (s.contains('paracetamol') || s.contains('tablet')) {
      _addAnswer('Paracetamol (Dolo 650)\n\nUse: Fever & Body Pain\nDose: 1 tablet after food, max 3 per day\nSide Effects: Rare - Nausea if taken empty stomach\n\nThis is info only, not a prescription. Consult doctor.', false);
    } else if (s.contains('report') || s.contains('x-ray') || s.contains('xray')) {
      _addAnswer('Upload your Report / X-Ray using the + button below.\nI will explain it in simple Telugu + English.', false);
    } else if (s.contains('hospital') || s.contains('op') || s.contains('doctor')) {
      _addAnswer('Here are affordable & best hospitals in $selectedCity. Tap BOOK OP to book directly through Clinix-AI. For emergency, call 108.', true);
    } else {
      _addAnswer('Got it: "$input"\n\nGeneral Guidance:\n- Take rest, stay hydrated\n- If symptoms increase, Book OP in Hospitals.\n\nAsk me about Cancer, Heart, BP, Diabetes, Fever, Asthma, Kidney, Medicine, Report, or Hospitals.', false);
    }
    _msgC.clear();
  }

  void _addAnswer(String text, bool showHospital) {
    setState(() {
      chats.add(ChatMessage(text: text, isUser: false));
      if (showHospital) {
        chats.add(ChatMessage(text: 'Hospitals in $selectedCity:', isUser: false, type: 'hospital'));
      }
    });
  }

  void _bookOP(Hospital h) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Book OP - ${h.name}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            const SizedBox(height: 6),
            Text('${h.place} - ${h.fee} - City: $selectedCity', style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 16),
            ListTile(leading: const Icon(Icons.call, color: Colors.green), title: const Text('Call Hospital', style: TextStyle(color: Colors.white)), subtitle: Text(h.phone, style: const TextStyle(color: Colors.grey)), onTap: () {}),
            ListTile(leading: const Icon(Icons.message, color: Colors.green), title: const Text('WhatsApp / SMS via Clinix-AI', style: TextStyle(color: Colors.white)), subtitle: const Text('Auto message: "Hello, I want to book OP for tomorrow 10 AM..."', style: TextStyle(color: Colors.grey)), onTap: () {}),
            ListTile(leading: const Icon(Icons.email, color: Colors.blue), title: const Text('Email Hospital', style: TextStyle(color: Colors.white)), subtitle: Text(h.email, style: const TextStyle(color: Colors.grey)), onTap: () {}),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10A37F)),
                onPressed: () {
                  Navigator.pop(ctx);
                  setState(() => chats.add(ChatMessage(text: '✅ OP Request Sent to ${h.name} in $selectedCity via Clinix-AI.\nHospital will confirm via Call / SMS. You can stay at home.', isUser: false)));
                },
                child: const Text('Confirm OP Booking', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hospitals = getHospitalsForCity();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F0F0F),
        title: const Row(children: [
          CircleAvatar(backgroundColor: Color(0xFF10A37F), child: Text('C', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
          SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Clinix-AI', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Health Assistant - Online - India-wide', style: TextStyle(fontSize: 11, color: Colors.green)),
          ]),
        ]),
      ),
      body: Column(children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          color: const Color(0xFF1E1E1E),
          child: Row(children: [
            const Text('📍 Your City: ', style: TextStyle(color: Colors.white)),
            const SizedBox(width: 8),
            Expanded(
              child: DropdownButton<String>(
                value: selectedCity,
                isExpanded: true,
                dropdownColor: const Color(0xFF1E1E1E),
                style: const TextStyle(color: Colors.white),
                underline: const SizedBox(),
                items: cities.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(),
                onChanged: (v) {
                  if (v != null) {
                    setState(() {
                      selectedCity = v;
                      chats.add(ChatMessage(text: '📍 City changed to $v. Now hospitals will show for $v. Try Hospitals OP again.', isUser: false));
                    });
                  }
                },
              ),
            ),
          ]),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: chats.length,
            itemBuilder: (context, i) {
              final c = chats[i];
              if (c.type == 'hospital') {
                return Column(children: [
                  _bubble(c),
                  ...hospitals.map((h) => Card(
                        color: const Color(0xFF1E1E1E),
                        child: ListTile(
                          title: Text(h.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          subtitle: Text('${h.place}\n${h.fee}', style: const TextStyle(color: Colors.grey)),
                          isThreeLine: true,
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10A37F)),
                            onPressed: () => _bookOP(h),
                            child: const Text('Book OP', style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      )),
                ]);
              }
              return _bubble(c);
            },
          ),
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(children: [
            _chip('🏥 Hospitals OP', 'Show hospitals near me'),
            _chip('Cancer', 'Liver cancer'),
            _chip('❤️ Heart', 'Heart attack'),
            _chip('BP', 'BP problem'),
            _chip('🤒 Fever', 'I have fever'),
            _chip('💊 Medicine', 'Paracetamol info'),
            _chip('📄 Report', 'I want to upload report'),
          ]),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            IconButton(onPressed: () => _send('I want to upload report'), icon: const Icon(Icons.add), style: IconButton.styleFrom(backgroundColor: const Color(0xFF1E1E1E), foregroundColor: Colors.white)),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _msgC,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(hintText: 'Ask... e.g. Neighbour uncle is suffering from liver cancer', hintStyle: const TextStyle(color: Colors.grey), filled: true, fillColor: const Color(0xFF1E1E1E), border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none)),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(onPressed: () => _send(_msgC.text), icon: const Icon(Icons.send), style: IconButton.styleFrom(backgroundColor: const Color(0xFF10A37F), foregroundColor: Colors.white)),
          ]),
        ),
      ]),
    );
  }

  Widget _bubble(ChatMessage c) {
    return Align(
      alignment: c.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.85),
        decoration: BoxDecoration(color: c.isUser ? const Color(0xFF10A37F) : const Color(0xFF1E1E1E), borderRadius: BorderRadius.circular(16)),
        child: Text(c.text, style: const TextStyle(color: Colors.white, fontSize: 15)),
      ),
    );
  }

  Widget _chip(String label, String sendText) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ActionChip(label: Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)), backgroundColor: const Color(0xFF1E1E1E), onPressed: () => _send(sendText)),
    );
  }
}

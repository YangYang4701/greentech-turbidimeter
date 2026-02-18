import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  final dbRef = FirebaseDatabase.instance.ref("sensor");

  double ntu = 0;
  double ppm = 0;

  @override
  void initState() {
    super.initState();

    dbRef.onValue.listen((event) {
      final data = event.snapshot.value as Map?;

      if (data != null) {
        setState(() {
          ntu = (data['ntu'] ?? 0).toDouble();
          ppm = (data['ppm'] ?? 0).toDouble();
        });
      }
    });
  }

  // ===== LOGIC =====

  bool ntuGood() => ntu <= 25;
  String ntuStatus() => ntu <= 25 ? "Jernih" : "Keruh";
  Color ntuColor() => ntu <= 25 ? const Color(0xFF1B8E3E) : Colors.red;

  String ppmStatus() {
    if (ppm < 300) return "Sangat Baik";
    if (ppm <= 500) return "Layak";
    return "Tidak Layak";
  }

  Color ppmColor() {
    if (ppm <= 500) return const Color(0xFF1B8E3E);
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF7FBF0),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              /// ================= HEADER =================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 30),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFFFFFFFF),
                      Color(0xFFB8DB80),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(45),
                  ),
                ),
                child: Row(
                  children: [

                    Image.asset(
                      "assets/logo/logo.png",
                      width: 60,
                    ),

                    const SizedBox(width: 16),

                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Tingkat Kekeruhan Air",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "GreenTech Turbid",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 35),

              /// ================= SENSOR CARD =================
              Wrap(
                spacing: 40,
                runSpacing: 30,
                alignment: WrapAlignment.center,
                children: [
                  buildCard(
                    value: ntu.toStringAsFixed(0),
                    label: "NTU",
                    status: ntuStatus(),
                    color: ntuColor(),
                  ),
                  buildCard(
                    value: ppm.toStringAsFixed(0),
                    label: "ppm",
                    status: ppmStatus(),
                    color: ppmColor(),
                  ),
                ],
              ),

              const SizedBox(height: 35),

              /// ================= INFO BOX =================
              infoBox(
                "Standar Kekeruhan (NTU)",
                "Menurut SNI 6773:2008, batas kekeruhan air bersih maksimal 25 NTU. Semakin rendah nilai, semakin jernih air.",
              ),

              const SizedBox(height: 20),

              infoBox(
                "Standar TDS Air Minum (PPM)",
                "Permenkes No. 2 Tahun 2023: batas maksimum TDS air minum 500 ppm. Nilai <300 ppm sangat baik, sedangkan >500 ppm tidak layak.",
              ),

              const SizedBox(height: 35),

              /// ================= BUTTON =================
              const GreenButton(
                text: "Kembali",
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ================= SENSOR CARD =================
  Widget buildCard({
    required String value,
    required String label,
    required String status,
    required Color color,
  }) {
    return Container(
      width: 200,
      height: 230,
      decoration: BoxDecoration(
        color: color.withOpacity(0.10),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: color, width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.30),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.water_drop, size: 48, color: color),
          const SizedBox(height: 10),

          Text(
            value,
            style: TextStyle(
              fontSize: 42,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),

          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              color: color,
            ),
          ),

          const SizedBox(height: 8),

          Text(
            status,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  // ================= INFO BOX =================
  Widget infoBox(String title, String text) {
    return Container(
      width: 650,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EFE6),
        borderRadius: BorderRadius.circular(20),
        border: const Border(
          left: BorderSide(color: Color(0xFF00A651), width: 6),
        ),
        boxShadow: const [
          BoxShadow(
            blurRadius: 12,
            color: Colors.black12,
            offset: Offset(0, 6),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.info_outline, color: Color(0xFF00A651)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 17, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

/// ================= GREEN BUTTON =================
class GreenButton extends StatefulWidget {
  final String text;

  const GreenButton({super.key, required this.text});

  @override
  State<GreenButton> createState() => _GreenButtonState();
}

class _GreenButtonState extends State<GreenButton> {
  bool hover = false;
  bool pressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => hover = true),
      onExit: (_) => setState(() {
        hover = false;
        pressed = false;
      }),
      child: GestureDetector(
        onTapDown: (_) => setState(() => pressed = true),
        onTapUp: (_) {
          setState(() => pressed = false);
          Navigator.pop(context);
        },
        onTapCancel: () => setState(() => pressed = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 200,
          height: 60,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: hover
                  ? [
                      const Color(0xFF19D760),
                      const Color(0xFF12B24C),
                    ]
                  : [
                      const Color(0xFF00C950),
                      const Color(0xFF00A63E),
                    ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.green.withOpacity(0.35),
                blurRadius: pressed ? 6 : 18,
                offset: Offset(0, pressed ? 3 : 10),
              ),
            ],
          ),
          child: Center(
            child: Text(
              widget.text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

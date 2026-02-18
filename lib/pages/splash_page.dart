import 'package:flutter/material.dart';
import 'dashboard_page.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  // ===== CUSTOM BUTTON WIDGET =====
  Widget greenButton({
    required BuildContext context,
    required String text,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      width: 200,
      height: 70,
      child: ElevatedButton(
        style: ButtonStyle(
          padding: MaterialStateProperty.all(EdgeInsets.zero),
          elevation: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) return 2;
            return 8;
          }),
          shape: MaterialStateProperty.all(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(28),
            ),
          ),

          // EFFECT HOVER + CLICK
          backgroundColor: MaterialStateProperty.resolveWith((states) {
            if (states.contains(MaterialState.pressed)) {
              return const Color(0xFF008F38); // klik
            }
            if (states.contains(MaterialState.hovered)) {
              return const Color(0xFF00B347); // hover
            }
            return const Color(0xFF00A63E); // normal
          }),

          shadowColor: MaterialStateProperty.all(
            const Color(0x3300A63E),
          ),
        ),

        onPressed: onPressed,

        child: Ink(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF00C950),
                Color(0xFF00A63E),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.all(Radius.circular(28)),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        /// BACKGROUND GRADIENT
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE8F5E9),
              Color(0xFFB2DF8A),
              Color(0xFF81C784),
            ],
          ),
        ),

        // ====== RESPONSIVE FIX (INI YANG HILANGIN OVERFLOW) ======
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [

                        /// ===== LOGO + TITLE =====
                        Column(
                          children: [
                            const SizedBox(height: 80),

                            Image.asset(
                              'assets/logo/logo.png',
                              width: 150,
                            ),

                            const SizedBox(height: 25),

                            const Text(
                              "GreenTechTurbid",
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF087F23),
                                letterSpacing: 1,
                              ),
                            ),

                            const SizedBox(height: 12),

                            const Text(
                              '"Monitoring Kekeruhan Air Jadi Lebih Mudah"',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 15,
                                fontStyle: FontStyle.italic,
                                color: Colors.black54,
                              ),
                            ),
                          ],
                        ),

                        /// ===== BUTTONS =====
                        Padding(
                          padding: const EdgeInsets.only(bottom: 70),
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 40,
                            runSpacing: 20,
                            children: [

                              /// MULAI UKUR
                              greenButton(
                                context: context,
                                text: "Mulai Ukur",
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const DashboardPage(),
                                    ),
                                  );
                                },
                              ),

                              /// KELUAR
                              greenButton(
                                context: context,
                                text: "Keluar",
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

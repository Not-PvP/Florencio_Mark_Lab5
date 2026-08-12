import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CPU Membership Card',
      debugShowCheckedModeBanner: false,
      home: const MembershipCardScreen(),
    );
  }
}

class MembershipCardScreen extends StatelessWidget {
  const MembershipCardScreen({super.key});

  static const facebookUrl =
      'https://www.facebook.com/CentralPhilippineUniversity.CPU';

  Future<void> _openFacebook() async {
    final uri = Uri.parse(facebookUrl);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue.shade900,
        foregroundColor: Colors.white,
        title: Row(
          children: [
            CachedNetworkImage(
              imageUrl: 'https://i.imgur.com/cPSJ0bd.png',
              height: 36,
              memCacheWidth: 108,
              filterQuality: FilterQuality.high,
              placeholder: (context, url) => const SizedBox(
                height: 36,
                width: 36,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
              errorWidget: (context, url, error) => const Icon(
                Icons.broken_image_outlined,
                color: Colors.white70,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'CPU Membership Card',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300, width: 2.5),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            padding: const EdgeInsets.all(2.5),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(17.5),
              child: Container(
                color: Colors.blue.shade900,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Stack(
                      children: [
                        CachedNetworkImage(
                          imageUrl: 'https://i.imgur.com/hLA89w2.png',
                          height: 170,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            height: 170,
                            color: Colors.blue.shade700,
                            child: const Center(
                              child: CircularProgressIndicator(
                                  color: Colors.white),
                            ),
                          ),
                          errorWidget: (context, url, error) => Container(
                            height: 170,
                            color: Colors.blue.shade700,
                            child: const Center(
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: Colors.white70,
                                size: 40,
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 170,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.blue.shade900.withValues(alpha: 0.15),
                                Colors.blue.shade900,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Transform.translate(
                            offset: const Offset(0, -53),
                            child: Column(
                              children: [
                                Container(
                                  width: 106,
                                  height: 106,
                                  padding: const EdgeInsets.all(3),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: Colors.amber.shade300,
                                        width: 3),
                                  ),
                                  child: ClipOval(
                                    child: CachedNetworkImage(
                                      imageUrl:
                                          'https://i.imgur.com/XJqNsqI.jpeg',
                                      width: 100,
                                      height: 100,
                                      fit: BoxFit.cover,
                                      placeholder: (context, url) =>
                                          const SizedBox(
                                        width: 100,
                                        height: 100,
                                        child: Center(
                                            child:
                                                CircularProgressIndicator()),
                                      ),
                                      errorWidget: (context, url, error) =>
                                          Container(
                                        width: 100,
                                        height: 100,
                                        color: Colors.grey.shade300,
                                        child: Icon(
                                          Icons.person,
                                          color: Colors.grey.shade600,
                                          size: 48,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: GoogleFonts.poppins(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                    children: [
                                      const TextSpan(text: 'Mark Angelo '),
                                      TextSpan(
                                        text: 'L. Florencio',
                                        style: TextStyle(
                                            color: Colors.amber.shade300),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Software Engineering',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: 13,
                                    color: Colors.blue.shade100,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'ID Number: 25-1950-84',
                                  style: GoogleFonts.poppins(
                                    fontSize: 12,
                                    color: Colors.blue.shade200,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                ElevatedButton.icon(
                                  onPressed: _openFacebook,
                                  icon: Icon(Icons.facebook,
                                      color: Colors.blue.shade900),
                                  label: Text(
                                    'Visit our Facebook',
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.blue.shade900,
                                    ),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.amber.shade300,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    elevation: 0,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
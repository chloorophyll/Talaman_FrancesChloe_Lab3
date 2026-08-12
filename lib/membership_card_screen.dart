import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

class MembershipCardScreen extends StatefulWidget {
  const MembershipCardScreen({super.key});

  @override
  State<MembershipCardScreen> createState() => _MembershipCardScreenState();
}

class _MembershipCardScreenState extends State<MembershipCardScreen> {
  final String memberName = "Frances Chloe Talaman";
  final String memberRole = "Member";
  final String orgName = "CPU Engineering Peer Facilitators";
  final String idNumber = "23-0650-49";
  final String photoUrl = "https://scontent.fmnl17-2.fna.fbcdn.net/v/t39.30808-6/730398290_27575545968801336_1779474821443691055_n.jpg?stp=dst-jpg_tt6&cstp=mx1080x1620&ctp=s1080x1620&_nc_cat=109&_nc_map=urlgen_bucketless&ccb=1-7&_nc_sid=6ee11a&_nc_eui2=AeGyLnT49W5DVTphjyPlhVoLC4hOIJYsJssLiE4gliwmy2zCYkiTYti1nx-ARaYEgbdu_APKqsNviFYj4nmWFudq&_nc_ohc=0PFfzHkou-cQ7kNvwFWZhZd&_nc_oc=AdpGNEz1nMJXKrfp-qvjokkhCq6X3ORHSL8g8zfAr43jl3NQR9hOH8Qf6eh5_14_tyc&_nc_zt=23&_nc_ht=scontent.fmnl17-2.fna&_nc_gid=Tljj-jtBiMjSg-NEnICO3Q&_nc_ss=7a2a8&oh=00_AQFb7T5zcDY09ygj9kmMNr4ftmrlhN8bA8kLkrl3cxoacQ&oe=6A81D7E6";
  final String orgUrl = "https://www.facebook.com/peerfacilitatorscoe";

  Future<void> _openOrgPage() async {
    final uri = Uri.parse(orgUrl);
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Membership Card",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.amber[200]!, Colors.amber[50]!],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Card(
              elevation: 12,
              shadowColor: Colors.amber.withOpacity(0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.amber.withOpacity(0.5),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: photoUrl,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => const SizedBox(
                            width: 120,
                            height: 120,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          errorWidget: (context, url, error) => Container(
                            width: 120,
                            height: 120,
                            color: Colors.grey[300],
                            child: const Icon(Icons.person, size: 60, color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      memberName,
                      style: GoogleFonts.poppins(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Role
                    Text(
                      memberRole,
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),

                    const Divider(height: 32, thickness: 1),

                    _buildInfoRow(Icons.groups, "Organization", orgName),
                    const SizedBox(height: 8),
                    _buildInfoRow(Icons.badge, "ID Number", idNumber),

                    const SizedBox(height: 24),

                    ElevatedButton.icon(
                      onPressed: _openOrgPage,
                      icon: const Icon(Icons.facebook),
                      label: const Text("Visit our Page"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber[500],
                        foregroundColor: Colors.black87,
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

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18, color: Colors.amber[800]),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            "$label: $value",
            style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
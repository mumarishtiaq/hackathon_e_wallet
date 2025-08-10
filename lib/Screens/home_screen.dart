import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.purple,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "CashEase",
                          style: GoogleFonts.poppins(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.amber[100],
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange, size: 18),
                        const SizedBox(width: 4),
                        Text(
                          "1,972 Points",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Balance Section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF6C2B9F), Color(0xFF8E44AD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Balance",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Rp 24.321.900",
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.remove_red_eye_outlined,
                            color: Colors.white,
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.copy, color: Colors.white),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildAction(Icons.send, "Transfer"),
                      _buildAction(Icons.account_balance_wallet, "Top Up"),
                      _buildAction(Icons.money, "Withdraw"),
                      _buildAction(Icons.more_horiz, "More"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Send Again
            _buildSectionHeader("Send Again"),
            SizedBox(
              height: 90,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildContact("Add New", Icons.add, isAdd: true),
                  _buildContact(
                    "Alexandria",
                    null,
                    imageUrl:
                        "https://randomuser.me/api/portraits/women/44.jpg",
                  ),
                  _buildContact(
                    "Immanuel",
                    null,
                    imageUrl: "https://randomuser.me/api/portraits/men/32.jpg",
                  ),
                  _buildContact(
                    "Kayshenia",
                    null,
                    imageUrl:
                        "https://randomuser.me/api/portraits/women/65.jpg",
                  ),
                  _buildContact(
                    "Ibra",
                    null,
                    imageUrl: "https://randomuser.me/api/portraits/men/51.jpg",
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Last Transactions
            _buildSectionHeader("Lastest Transaction"),
            _buildTransaction(
              "Transfer",
              "Yesterday • 19:12",
              -600000,
              Icons.send,
            ),
            _buildTransaction(
              "Top Up",
              "May 29, 2023 • 19:02",
              260000,
              Icons.account_balance_wallet,
            ),
            _buildTransaction(
              "Internet",
              "May 16, 2023 • 17:34",
              -350000,
              Icons.wifi,
            ),
          ],
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.purple,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: "Report"),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  // Quick action button
  Widget _buildAction(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(icon, color: Colors.purple),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: GoogleFonts.poppins(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  // Section header with "See all"
  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "See all",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.green[700]),
          ),
        ],
      ),
    );
  }

  // Contact avatar
  Widget _buildContact(
    String name,
    IconData? icon, {
    String? imageUrl,
    bool isAdd = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: isAdd ? Colors.purple[50] : Colors.grey[300],
            backgroundImage: imageUrl != null ? NetworkImage(imageUrl) : null,
            child: isAdd ? Icon(icon, color: Colors.purple) : null,
          ),
          const SizedBox(height: 6),
          Text(
            name,
            style: GoogleFonts.poppins(fontSize: 12),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // Transaction row
  Widget _buildTransaction(
    String title,
    String date,
    double amount,
    IconData icon,
  ) {
    bool isPositive = amount > 0;
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.purple[50],
        child: Icon(icon, color: Colors.purple),
      ),
      title: Text(
        title,
        style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
      ),
      subtitle: Text(date, style: GoogleFonts.poppins(fontSize: 12)),
      trailing: Text(
        "${isPositive ? '+' : '-'}Rp ${amount.abs()}",
        style: GoogleFonts.poppins(
          color: isPositive ? Colors.green : Colors.red,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

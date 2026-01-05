import 'package:ecommerce/screens/accounts/gst_detail_screen.dart';
import 'package:ecommerce/screens/seller/setting_widgets/gst_detail_widget.dart';
import 'package:flutter/material.dart';
import 'package:ecommerce/constants/app_text_styles.dart';
import 'package:ecommerce/constants/my_color_constants.dart';
import 'package:ecommerce/widgets/common_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0F0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildStatsCard(),
            const SizedBox(height: 16),
            _buildBecomeSellerCard(context),
            const SizedBox(height: 20),
            _buildAccountSettings(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ---------------- HEADER ----------------
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 45),
      decoration: BoxDecoration(
        color: MyColorConstants.textPrimaryAccent,
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(30),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: const Text(
              'P',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Priya Sharma',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'priya.sharma@email.com',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Member since Dec 2023',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit, color: Colors.white),
          )
        ],
      ),
    );
  }

  // ---------------- STATS CARD ----------------
  Widget _buildStatsCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _statItem(Icons.shopping_bag, '12', 'Orders'),
              _statItem(Icons.favorite, '8', 'Wishlist'),
              _statItem(Icons.account_balance_wallet, '₹500', 'Wallet'),
              _statItem(Icons.card_giftcard, '120 pts', 'Rewards'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statItem(IconData icon, String value, String label) {
    return Column(
      children: [
        CircleAvatar(
          radius: 20,
          backgroundColor:
          MyColorConstants.textPrimaryAccent.withOpacity(0.1),
          child: Icon(icon,
              size: 20, color: MyColorConstants.textPrimaryAccent),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.black54,
          ),
        ),
      ],
    );
  }

  // ---------------- BECOME SELLER ----------------
  Widget _buildBecomeSellerCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: InkWell(
        onTap: (){
           Navigator.push(context, MaterialPageRoute(builder:
               (context)=>
                   GstDetailScreen()));
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFFF3B34C), Color(0xFFE9A52E)],
            ),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Colors.black12,
                child: Icon(Icons.star, color: Colors.black),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Become a Seller',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Start selling your kurtis today',
                      style: TextStyle(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- ACCOUNT SETTINGS ----------------
  Widget _buildAccountSettings() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Account Settings',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          _settingsTile(
            Icons.shopping_bag,
            'My Orders',
            'Track, return or buy things again',
          ),
          _settingsTile(
            Icons.favorite,
            'My Wishlist',
            'Your saved items',
          ),
          _settingsTile(
            Icons.location_on,
            'Saved Addresses',
            'Manage delivery addresses',
          ),
          _settingsTile(
            Icons.logout,
            'Logout',
            '',
            isLogout: true,
          ),
        ],
      ),
    );
  }

  Widget _settingsTile(
      IconData icon,
      String title,
      String subtitle, {
        bool isLogout = false,
      }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor:
          MyColorConstants.textPrimaryAccent.withOpacity(0.1),
          child: Icon(icon,
              color: isLogout
                  ? Colors.red
                  : MyColorConstants.textPrimaryAccent),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isLogout ? Colors.red : Colors.black,
          ),
        ),
        subtitle:
        subtitle.isNotEmpty ? Text(subtitle, style: const TextStyle(fontSize: 12)) : null,
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}

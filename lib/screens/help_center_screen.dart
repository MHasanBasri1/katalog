import 'package:flutter/material.dart';

class HelpCenterScreen extends StatelessWidget {
  const HelpCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF6ED),
      appBar: AppBar(
        title: const Text(
          "Pusat Bantuan",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "FAQ (Bantuan Populer)",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 15),
          _buildFaqItem(
            context,
            "Bagaimana cara membatalkan pesanan?",
            "Pesanan dapat dibatalkan jika status masih 'Sedang Dikemas'. Buka Riwayat Pesanan dan klik 'Batalkan'.",
          ),
          _buildFaqItem(
            context,
            "Kartu kredit apa saja yang didukung?",
            "Kami mendukung pembayaran Visa, Mastercard, dan JCB dari berbagai bank.",
          ),
          _buildFaqItem(
            context,
            "Barang yang sampai rusak/cacat",
            "Anda dapat mengajukan retur dalam 3x24 jam sejak barang diterima sesuai sistem resi.",
          ),
          const SizedBox(height: 30),
          const Text(
            "Hubungi Kami",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 15),
          ListTile(
            leading: const Icon(Icons.forum_outlined, color: Colors.blue),
            title: const Text("Chat Customer Service"),
            subtitle: const Text("Respon dalam 2-5 menit"),
            trailing: const Icon(Icons.chevron_right),
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            onTap: () {},
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: const Icon(Icons.email_outlined, color: Colors.orange),
            title: const Text("Kirim Email"),
            subtitle: const Text("help@supermall.com"),
            trailing: const Icon(Icons.chevron_right),
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildFaqItem(BuildContext context, String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        collapsedIconColor: const Color(0xFFFF9B44),
        iconColor: const Color(0xFFFF9B44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        childrenPadding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        children: [
          Text(
            content,
            style: const TextStyle(
              color: Colors.grey,
              height: 1.5,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

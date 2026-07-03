import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  final String nama;
  final String role;

  const DashboardPage({
    super.key,
    this.nama = "Admin",
    this.role = "admin",
  });

  bool get isAdmin => role == "admin";

  @override
  Widget build(BuildContext context) {
    final Color mainColor =
        isAdmin ? const Color(0xff2f6fa3) : const Color(0xff10b981);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            isAdmin ? "Dashboard Admin" : "Dashboard Petugas",
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: Color(0xff1f2937),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            isAdmin
                ? "Kelola seluruh data inventori barang"
                : "Kelola pencatatan barang masuk dan barang keluar",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: menuCard(
                  title: "Barang",
                  subtitle: isAdmin ? "Kelola stok barang" : "Lihat data barang",
                  icon: Icons.inventory_2_rounded,
                  color: const Color(0xff2f80ed),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: menuCard(
                  title: "Barang Masuk",
                  subtitle: "Catat stok masuk",
                  icon: Icons.login_rounded,
                  color: const Color(0xff10b981),
                ),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: menuCard(
                  title: "Barang Keluar",
                  subtitle: "Catat stok keluar",
                  icon: Icons.logout_rounded,
                  color: const Color(0xffef4444),
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 2,
                child: welcomeCard(mainColor),
              ),
              const SizedBox(width: 18),
              Expanded(
                child: accessCard(mainColor),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget menuCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffe5e7eb)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              icon,
              color: color,
              size: 30,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff111827),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget welcomeCard(Color mainColor) {
    return Container(
      height: 270,
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xffe5e7eb)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 95,
            height: 95,
            decoration: BoxDecoration(
              color: mainColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(26),
            ),
            child: Icon(
              isAdmin
                  ? Icons.admin_panel_settings_rounded
                  : Icons.assignment_turned_in_rounded,
              size: 54,
              color: mainColor,
            ),
          ),

          const SizedBox(width: 26),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Selamat Datang, $nama",
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff111827),
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  isAdmin ? "Admin Sistem Inventori" : "Petugas Inventori",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                    color: mainColor,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  isAdmin
                      ? "Anda dapat mengelola data barang, kategori, supplier, barang masuk dan barang keluar."
                      : "Anda dapat melihat data barang serta mencatat barang masuk dan barang keluar.",
                  style: const TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 18),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xfff8fafc),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: const Color(0xffe5e7eb)),
                  ),
                  child: Text(
                    isAdmin ? "Akses penuh sistem" : "Akses petugas gudang",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Color(0xff374151),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget accessCard(Color mainColor) {
    return Container(
      height: 270,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: mainColor,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: mainColor.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inventory_2_rounded,
              color: Colors.white,
              size: 70,
            ),

            const SizedBox(height: 20),

            Text(
              isAdmin ? "Administrator" : "Petugas Inventori",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              isAdmin
                  ? "Mengelola seluruh data inventori"
                  : "Mencatat barang masuk dan barang keluar",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
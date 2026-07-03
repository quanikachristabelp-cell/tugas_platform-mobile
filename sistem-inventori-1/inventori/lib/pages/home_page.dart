import 'package:flutter/material.dart';
import '../login_page.dart';
import 'barang_page.dart';
import 'dashboard_page.dart';
import 'kategori_page.dart';
import 'supplier_page.dart';
import 'barang_masuk_page.dart';
import 'barang_keluar_page.dart';

class HomePage extends StatefulWidget {
  final String nama;
  final String role;

  const HomePage({
    super.key,
    required this.nama,
    required this.role,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedMenu = 0;

  final Color primaryColor = const Color(0xff2f6fa3);
  final Color backgroundColor = const Color(0xfff5f7fa);

  bool get isAdmin => widget.role == "admin";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Row(
        children: [
          Container(
            width: 245,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 14,
                  offset: const Offset(4, 0),
                ),
              ],
            ),
            child: Column(
              children: [
                const SizedBox(height: 26),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: primaryColor.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          Icons.inventory_2_rounded,
                          size: 29,
                          color: primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "INV",
                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff111827),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                Divider(
                  height: 1,
                  color: Colors.grey.withOpacity(0.22),
                ),

                const SizedBox(height: 18),

                menuItem(0, Icons.dashboard_rounded, "Dashboard"),
                menuItem(1, Icons.inventory_2_rounded, "Barang"),

                if (isAdmin)
                  menuItem(2, Icons.category_rounded, "Kategori"),

                if (isAdmin)
                  menuItem(3, Icons.local_shipping_rounded, "Supplier"),

                menuItem(4, Icons.login_rounded, "Barang Masuk"),
                menuItem(5, Icons.logout_rounded, "Barang Keluar"),

                const Spacer(),

                menuItem(6, Icons.power_settings_new_rounded, "Logout"),

                const SizedBox(height: 20),
              ],
            ),
          ),

          Expanded(
            child: Column(
              children: [
                Container(
                  height: 82,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.035),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Flexible(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "SISTEM INVENTORI BARANG",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Color(0xff2f6fa3),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Dashboard pengelolaan data inventori",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 20),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 15,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xfff8fafc),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: const Color(0xffe5e7eb),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: primaryColor.withOpacity(0.12),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.person_rounded,
                                color: primaryColor,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              "${widget.nama} (${widget.role})",
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xff111827),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: getPage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget menuItem(
    int index,
    IconData icon,
    String title,
  ) {
    bool selected = selectedMenu == index;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 5,
      ),
      child: Material(
        color: selected ? const Color(0xffe8f1fa) : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: () {
            if (index == 6) {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  title: const Text(
                    "Logout",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  content: const Text("Yakin ingin logout?"),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text("Batal"),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pop(context);

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginPage(),
                          ),
                        );
                      },
                      child: const Text("Logout"),
                    ),
                  ],
                ),
              );

              return;
            }

            setState(() {
              selectedMenu = index;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 12,
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: selected
                        ? primaryColor.withOpacity(0.14)
                        : Colors.grey.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    icon,
                    size: 21,
                    color: selected ? primaryColor : Colors.black54,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontWeight: selected ? FontWeight.bold : FontWeight.w500,
                      color: selected
                          ? primaryColor
                          : const Color(0xff374151),
                    ),
                  ),
                ),
                if (selected && index != 6)
                  Container(
                    width: 6,
                    height: 28,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget getPage() {
    switch (selectedMenu) {
      case 0:
        return DashboardPage(
          nama: widget.nama,
          role: widget.role,
        );

      case 1:
        return BarangPage(
          role: widget.role,
        );

      case 2:
        if (isAdmin) {
          return const KategoriPage();
        }
        return DashboardPage(
          nama: widget.nama,
          role: widget.role,
        );

      case 3:
        if (isAdmin) {
          return const SupplierPage();
        }
        return DashboardPage(
          nama: widget.nama,
          role: widget.role,
        );

      case 4:
        return const BarangMasukPage();

      case 5:
        return const BarangKeluarPage();

      default:
        return DashboardPage(
          nama: widget.nama,
          role: widget.role,
        );
    }
  }
}
import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(const SeghutApp());

const Color ink = Color(0xFF080B14);
const Color purple = Color(0xFF9B72FF);
const Color cyan = Color(0xFF45E6D0);
const Color red = Color(0xFFE83D62);

class SeghutApp extends StatelessWidget {
  const SeghutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SEGHUT CRASH',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: ink,
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: purple,
          brightness: Brightness.dark,
        ),
      ),
      home: const MainNavigation(),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int page = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: page,
        children: const [
          LandingDashboard(),
          AccountDashboard(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: page,
        onDestinationSelected: (value) => setState(() => page = value),
        backgroundColor: const Color(0xFF101522),
        indicatorColor: purple.withOpacity(.20),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.manage_accounts_rounded),
            label: 'Manajemen',
          ),
        ],
      ),
    );
  }
}

class GlassPanel extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color tint;
  final double blur;

  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 24,
    this.tint = Colors.white,
    this.blur = 18,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: tint.withOpacity(.075),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withOpacity(.14)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white.withOpacity(.12),
                Colors.white.withOpacity(.025),
              ],
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF101B2A), Color(0xFF090B15), Color(0xFF170D28)],
              ),
            ),
          ),
          Positioned(
            top: -100,
            right: -70,
            child: _glow(250, purple.withOpacity(.22)),
          ),
          Positioned(
            top: 360,
            left: -100,
            child: _glow(240, cyan.withOpacity(.12)),
          ),
          Positioned(
            bottom: -100,
            right: -80,
            child: _glow(260, red.withOpacity(.12)),
          ),
        ],
      ),
    );
  }

  Widget _glow(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [BoxShadow(color: color, blurRadius: 100, spreadRadius: 35)],
        ),
      );
}

class LandingDashboard extends StatelessWidget {
  const LandingDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const AmbientBackground(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            children: [
              Row(
                children: [
                  const Icon(Icons.blur_on_rounded, color: cyan, size: 28),
                  const SizedBox(width: 9),
                  const Text('SEGHUT',
                      style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 2)),
                  const Spacer(),
                  _smallPill('V2'),
                  const SizedBox(width: 8),
                  _smallPill('ONLINE'),
                ],
              ),
              const SizedBox(height: 22),
              ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Container(
                  height: 178,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF34235F), Color(0xFF122B42), Color(0xFF35143F)],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(right: -20, top: -35,
                        child: Icon(Icons.blur_on, size: 210, color: cyan.withOpacity(.12))),
                      Positioned(left: 18, bottom: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('WELCOME TO', style: TextStyle(letterSpacing: 3, color: Colors.white70)),
                            SizedBox(height: 5),
                            Text('SEGHUT CRASH', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
                            Text('STABIL  •  TERBARU  •  TERINTEGRASI',
                                style: TextStyle(fontSize: 9, color: cyan, letterSpacing: 1.4)),
                          ],
                        )),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: const [
                  Expanded(child: FeatureTile(icon: Icons.terminal, title: 'TERMUX', subtitle: 'Install di HP')),
                  SizedBox(width: 10),
                  Expanded(child: FeatureTile(icon: Icons.dns_rounded, title: 'VPS', subtitle: 'Server 24/7')),
                  SizedBox(width: 10),
                  Expanded(child: FeatureTile(icon: Icons.smart_toy_rounded, title: 'UBOT', subtitle: 'Bot per user')),
                ],
              ),
              const SizedBox(height: 18),
              GlassPanel(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(children: [
                      Icon(Icons.palette_outlined, color: cyan),
                      SizedBox(width: 10),
                      Text('PILIH TEMA', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.4)),
                    ]),
                    const SizedBox(height: 8),
                    const Text('Tampilan aplikasi dengan efek kaca transparan.',
                        style: TextStyle(color: Colors.white60, fontSize: 12)),
                    const SizedBox(height: 15),
                    Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: purple.withOpacity(.18),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: purple.withOpacity(.55)),
                      ),
                      child: const Row(children: [
                        Icon(Icons.check_circle, color: cyan),
                        SizedBox(width: 10),
                        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text('SEGHUT LIQUID GLASS', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 4),
                          Text('Tema kaca aktif untuk dashboard', style: TextStyle(fontSize: 11, color: Colors.white70)),
                        ])),
                        Text('AKTIF', style: TextStyle(color: cyan, fontSize: 10, fontWeight: FontWeight.bold)),
                      ]),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _actionButton(context, 'LOGIN TO APK', Icons.login_rounded, true,
                  () => _message(context, 'Hubungkan tombol ini ke sistem login API.')),
              const SizedBox(height: 12),
              _actionButton(context, 'BELI AKSES', Icons.shopping_bag_outlined, false,
                  () => _message(context, 'Tambahkan tautan pembelian akses.')),
              const SizedBox(height: 12),
              _actionButton(context, 'HUBUNGI SUPPORT', Icons.headset_mic_outlined, false,
                  () => _message(context, 'Tambahkan tautan Telegram support.')),
            ],
          ),
        ),
      ],
    );
  }

  Widget _smallPill(String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(.08),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: Colors.white.withOpacity(.18)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 10, letterSpacing: 1)),
      );

  Widget _actionButton(BuildContext context, String text, IconData icon,
      bool primary, VoidCallback onTap) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: GlassPanel(
          radius: 18,
          padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 18),
          tint: primary ? purple : Colors.white,
          child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(icon, color: primary ? Colors.white : cyan),
            const SizedBox(width: 12),
            Text(text, style: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.3)),
          ]),
        ),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 20,
      padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 7),
      child: Column(children: [
        Icon(icon, color: cyan, size: 27),
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 4),
        Text(subtitle, textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white60, fontSize: 10)),
      ]),
    );
  }
}

class AccountDashboard extends StatelessWidget {
  const AccountDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const AmbientBackground(),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
            children: [
              Row(children: [
                IconButton(
                  onPressed: () => Navigator.maybePop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                const Spacer(),
                _tag('STORAN 5K', cyan),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: () => _message(context, 'Data diperbarui dari server setelah API dihubungkan.'),
                  icon: const Icon(Icons.refresh_rounded),
                ),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                const Expanded(child: Text('Manajemen Akun',
                    style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold))),
                _tag('OWNER', red),
              ]),
              const SizedBox(height: 6),
              const Text('Kelola penjualan, pembuatan akun buyer & status pembayaran',
                  style: TextStyle(color: Colors.white60, fontSize: 12)),
              const SizedBox(height: 20),
              _incomeCard(),
              const SizedBox(height: 24),
              const Text('AKSI MANAJEMEN',
                  style: TextStyle(color: Colors.white60, fontWeight: FontWeight.bold, letterSpacing: 1)),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(child: _manageCard(context, Icons.person_add_alt_1, 'Buat Akun Buyer',
                    'Buat akun buyer baru', 'Buat Akun', red)),
                const SizedBox(width: 12),
                Expanded(child: _manageCard(context, Icons.person_remove_alt_1, 'Hapus Akun Buyer',
                    'Kelola dan hapus akun buyer', 'Kelola', Colors.white24)),
              ]),
              const SizedBox(height: 14),
              GlassPanel(
                child: const ExpansionTile(
                  tilePadding: EdgeInsets.zero,
                  childrenPadding: EdgeInsets.only(bottom: 8),
                  leading: Icon(Icons.menu_book_rounded, color: cyan),
                  title: Text('Panduan Pembuatan Akun',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                  subtitle: Text('Ketentuan pembuatan akun buyer',
                      style: TextStyle(color: Colors.white60, fontSize: 11)),
                  children: [
                    Text('Isi data akun dengan benar. Pastikan pembayaran dan bukti transaksi diverifikasi melalui sistem resmi.',
                        style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              GlassPanel(
                tint: red,
                child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(Icons.gpp_maybe_rounded, color: Color(0xFFFF7890)),
                    SizedBox(width: 9),
                    Expanded(child: Text('Peringatan Risiko & Aturan',
                        style: TextStyle(color: Color(0xFFFF9AAA), fontWeight: FontWeight.bold))),
                  ]),
                  SizedBox(height: 12),
                  Text('• Dilarang mengubah atau memalsukan bukti transaksi.',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  SizedBox(height: 7),
                  Text('• Pastikan status pembayaran diverifikasi sebelum akun diaktifkan.',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                  SizedBox(height: 7),
                  Text('• Penyalahgunaan panel dapat mengakibatkan pencabutan akses.',
                      style: TextStyle(color: Colors.white70, fontSize: 12)),
                ]),
              ),
              const SizedBox(height: 20),
              GlassPanel(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Expanded(child: Text('Daftar Akun Buyer',
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16))),
                    _tag('1 AKUN', red),
                  ]),
                  const SizedBox(height: 14),
                  Row(children: [
                    Expanded(child: _statusChip('Semua (1)', true)),
                    const SizedBox(width: 7),
                    Expanded(child: _statusChip('DP (1)', false)),
                    const SizedBox(width: 7),
                    Expanded(child: _statusChip('Lunas (0)', false)),
                  ]),
                  const SizedBox(height: 16),
                  const Divider(color: Colors.white12),
                  const ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: CircleAvatar(
                      backgroundColor: Color(0x33E83D62),
                      child: Icon(Icons.person_outline, color: Color(0xFFFF829A)),
                    ),
                    title: Text('Buyer Account'),
                    subtitle: Text('Status: Menunggu verifikasi',
                        style: TextStyle(color: Colors.orangeAccent, fontSize: 11)),
                    trailing: Icon(Icons.chevron_right_rounded),
                  ),
                ]),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _incomeCard() {
    return GlassPanel(
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: red.withOpacity(.25),
              shape: BoxShape.circle,
              border: Border.all(color: red.withOpacity(.5)),
            ),
            child: const Icon(Icons.account_balance_wallet_rounded, color: Color(0xFFFF829A)),
          ),
          const SizedBox(width: 12),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Total Penghasilan', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 3),
            Text('Ringkasan pendapatan akun', style: TextStyle(color: Colors.white60, fontSize: 11)),
          ])),
          _tag('RUPIAH', cyan),
        ]),
        const SizedBox(height: 22),
        const Text('Rp 100.000',
            style: TextStyle(fontSize: 29, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text('Hari ini: Rp 100.000',
            style: TextStyle(color: Colors.white60, fontSize: 11)),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(.25),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withOpacity(.07)),
          ),
          child: const Row(children: [
            Expanded(child: _Metric(value: '1', label: 'Total Buyer', color: Color(0xFFFF829A))),
            Expanded(child: _Metric(value: '0', label: 'Lunas', color: Color(0xFF38E6A0))),
            Expanded(child: _Metric(value: '1', label: 'Status DP', color: Colors.orangeAccent)),
          ]),
        ),
      ]),
    );
  }

  Widget _manageCard(BuildContext context, IconData icon, String title,
      String subtitle, String button, Color color) {
    return GlassPanel(
      radius: 23,
      padding: const EdgeInsets.all(14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
        const SizedBox(height: 7),
        Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 11)),
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: color.withOpacity(.75),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            onPressed: () => _message(context, '$button perlu dihubungkan ke endpoint manajemen akun.'),
            child: Text(button),
          ),
        ),
      ]),
    );
  }

  Widget _statusChip(String text, bool selected) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      decoration: BoxDecoration(
        color: selected ? red.withOpacity(.75) : Colors.black.withOpacity(.28),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(.10)),
      ),
      child: Text(text, textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
    );
  }

  Widget _tag(String text, Color color) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: color.withOpacity(.12),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: color.withOpacity(.45)),
        ),
        child: Text(text, style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold)),
      );
}

class _Metric extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _Metric({required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Text(value, style: TextStyle(color: color, fontSize: 20, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(color: Colors.white60, fontSize: 10)),
    ]);
  }
}

void _message(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
  );
}

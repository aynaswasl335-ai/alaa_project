import 'package:flutter/material.dart';
import 'dart:async';
import 'Add_Report_Screen.dart';
import 'MapScreen.dart';

class Report {
  final int id;
  final String summary;
  final String status;
  Report({required this.id, required this.summary, required this.status});
}

class ReportService {
  Future<List<Report>> fetchReports() async {
    await Future.delayed(const Duration(seconds: 2));
    return [
      Report(id: 1, summary: 'تسرب مياه في الشارع الرئيسي.', status: 'مفتوح'),
      Report(id: 2, summary: 'عمود إنارة لا يعمل منذ أسبوع.', status: 'مغلق'),
      Report(id: 3, summary: 'تجمع قمامة في حديقة الحي.', status: 'قيد التحقيق'),
    ];
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const HomePage(),
    const SettingsPage(),
    const ProfilePage(),
    const AboutUsPage(),
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('منصة رصد'),
        actions: [
          IconButton(icon: const Icon(Icons.search), tooltip: 'بحث', onPressed: () {}),
          IconButton(icon: const Icon(Icons.notifications_outlined), tooltip: 'الإشعارات', onPressed: () {}),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,

        backgroundColor: theme.cardColor,
        selectedItemColor: theme.primaryColor,
        unselectedItemColor: Colors.grey,
        elevation: 4,
        // ----------------------
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'الإعدادات'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'الحساب'),
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'حول'),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Report>> _reportsFuture;
  final ReportService _reportService = ReportService();

  @override
  void initState() {
    super.initState();
    _loadReports();
  }

  void _loadReports() {
    setState(() {
      _reportsFuture = _reportService.fetchReports();
    });
  }

  Future<void> _refreshReports() async {
    _loadReports();
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: _refreshReports,
      color: Theme.of(context).primaryColor,
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildHeader(context),
          const SizedBox(height: 24),
          _buildSectionTitle(context, 'آخر البلاغات'),
          const SizedBox(height: 16),
          _buildReportsList(),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      color: theme.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text('هل لديك بلاغ جديد؟', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.add_circle_outline),
              label: const Text('إضافة بلاغ جديد'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const AddReportScreen())),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: theme.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              icon: const Icon(Icons.map_outlined),
              label: const Text('عرض خريطة الحوادث'),
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FakeMapScreen())),
              style: TextButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                foregroundColor: theme.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
    );
  }

  Widget _buildReportsList() {
    return FutureBuilder<List<Report>>(
      future: _reportsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text('خطأ في تحميل البيانات: ${snapshot.error}'));
        }
        final reports = snapshot.data ?? [];
        if (reports.isEmpty) {
          return const Center(child: Text('لا توجد بلاغات حالياً.'));
        }
        return ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: reports.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) => _buildReportCard(context, reports[index]),
        );
      },
    );
  }

  Widget _buildReportCard(BuildContext context, Report report) {
    final statusColor = _getStatusColor(report.status);
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      color: theme.cardColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(width: 10, height: 60, decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(5))),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('بلاغ رقم #${report.id}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(height: 4),
                    Text(report.summary, style: TextStyle(color: Colors.grey[600], fontSize: 14), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                child: Text(report.status, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'مفتوح': return Colors.green;
      case 'مغلق': return Colors.red;
      case 'قيد التحقيق': return Colors.orange;
      default: return Colors.grey;
    }
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('صفحة الإعدادات', style: Theme.of(context).textTheme.headlineMedium));
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('صفحة الحساب الشخصي', style: Theme.of(context).textTheme.headlineMedium));
  }
}

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('صفحة حول التطبيق', style: Theme.of(context).textTheme.headlineMedium));
  }
}

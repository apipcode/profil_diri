import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  const Page2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Profil'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header dengan foto profil
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 80,
                    backgroundImage: AssetImage('images/profile.png'),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Habiburramdhan Lesmana',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Mobile Developer',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),
            
            // Section About Me
            _buildSectionTitle('About Me'),
            SizedBox(height: 10),
            Text(
              'Saya adalah siswa SMK Wikrama yang passionate dalam pengembangan aplikasi mobile. '
              'Saat ini sedang belajar Flutter untuk membuat aplikasi Android dan iOS.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 20),
            
            // Section Skills
            _buildSectionTitle('Skills'),
            SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildSkillChip('Flutter'),
                _buildSkillChip('Dart'),
                _buildSkillChip('Android'),
                _buildSkillChip('UI/UX Design'),
                _buildSkillChip('Firebase'),
              ],
            ),
            SizedBox(height: 20),
            
            // Section Contact
            _buildSectionTitle('Contact Info'),
            SizedBox(height: 10),
            _buildContactItem(Icons.email, 'habiburramdhan@gmail.com'),
            _buildContactItem(Icons.phone, '+62 812-9170-5509'),
            _buildContactItem(Icons.location_on, 'Bogor, Indonesia'),
            _buildContactItem(Icons.web, 'www.portfolio.com'),
            
            SizedBox(height: 20),
            
            // Section Education
            _buildSectionTitle('Education'),
            SizedBox(height: 10),
            _buildEducationItem(
              'SMK Wikrama Bogor',
              'Rekayasa Perangkat Lunak',
              '2022 - 2025',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.blue,
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.blue.shade100,
      labelStyle: TextStyle(color: Colors.blue.shade800),
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          SizedBox(width: 10),
          Text(text, style: TextStyle(fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildEducationItem(String institution, String major, String period) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              institution,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Text(major, style: TextStyle(color: Colors.grey[600])),
            Text(period, style: TextStyle(color: Colors.grey[500], fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:kopiku/shared/theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> info = [
      {'label': 'Alamat', 'value': 'Jl. Kopi Nikmat No. 123, Jakarta Selatan'},
      {'label': 'Jam Buka', 'value': 'Setiap Hari, 08:00 - 22:00 WIB'},
      {'label': 'Instagram', 'value': '@kopiku_app'},
      {'label': 'WhatsApp', 'value': '0812-3456-7890'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Kopiku')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                'KOPIKU',
                style: AppTextStyles.title.copyWith(fontSize: 32, letterSpacing: 4),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Kopiku adalah aplikasi coffeeshop modern yang menyajikan kopi pilihan terbaik dari seluruh nusantara. Kami berkomitmen untuk memberikan pengalaman minum kopi yang tak terlupakan bagi setiap pelanggan kami.',
              style: AppTextStyles.body,
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 32),
            Text('Informasi Kontak', style: AppTextStyles.subtitle),
            const SizedBox(height: 16),
            ...info.map((item) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 100,
                        child: Text(item['label']!,
                            style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold)),
                      ),
                      const Text(': '),
                      Expanded(child: Text(item['value']!, style: AppTextStyles.body)),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

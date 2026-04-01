import 'package:flutter/material.dart';
import '../theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      // Spacing di figma kayaknya agak rapet di pinggir
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Semua rata kiri
        children: [
          // FOTO PROFIL (Sekarang pake ukuran spesifik biar gak kegedean)
        Container(
            height: 120, // Tetep kotak kecil biar mirip figma
            width: 120,
            decoration: BoxDecoration(
              image: const DecorationImage(
                // GANTI LINK DI SINI:
                image: NetworkImage('https://dk2dv4ezy246u.cloudfront.net/widgets/sS7e1q7H141_large.jpg'),
                fit: BoxFit.cover, // Biar wajahnya pas di tengah kotak
              ),
              borderRadius: BorderRadius.circular(16), // Border radius
            ),
          ),
          const SizedBox(height: 24), // Jarak foto ke label
          
          // LABEL CREATIVE DIRECTOR
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFB3CEE5), // Warna biru muda
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              "CREATIVE DIRECTOR", 
              style: TextStyle(
                fontSize: 10, 
                fontWeight: FontWeight.bold, 
                color: AppTheme.primaryTeal, // Warna teal
                letterSpacing: 0.5, // Sedikit renggang teksnya biar mirip figma
              ),
            ),
          ),
          const SizedBox(height: 16), // Jarak label ke nama
          
          // NAMA (Alexandria Chen)
          const Text(
            "Alexandria Chen", 
            style: TextStyle(
              fontSize: 32, // Ukuran di figma gede banget
              fontWeight: FontWeight.bold, 
              color: AppTheme.textDark, // Warna hitam pekat
              height: 1.1, // Jarak antar baris teks (kalau namanya panjang)
            ),
          ),
          const SizedBox(height: 16), // Jarak nama ke deskripsi
          
          // DESKRIPSI (Architecting digital experiences...)
          // Pake Padding kiri biar ada efek 'quote' di figma
          Padding(
            padding: const EdgeInsets.only(left: 12),
            child: const Text(
              "Architecting digital experiences at the intersection of aesthetic precision and functional clarity. Dedicated to the 'Atelier' philosophy of curated design.",
              style: TextStyle(
                fontSize: 15, // Ukuran figma
                color: Colors.grey, // Warna abu-abu
                height: 1.6, // Jarak antar baris biar gak pusing bacanya
              ),
            ),
          ),
          const SizedBox(height: 40), // Jarak akhir ke bottom nav
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WorkshopPage(),
    ));

class WorkshopPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const primary = Color(0xFF4F46E5);
    const bgColor = Color(0xFFF1F5F9);
    const cardColor = Colors.white;
    const textDark = Color(0xFF1E293B);
    const textLight = Color(0xFF64748B);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: Text("Workshop", style: TextStyle(fontWeight: FontWeight.w700)),
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(20),
        itemCount: 3,
        itemBuilder: (context, index) {
          final isDev = index == 1;
          return Container(
            margin: EdgeInsets.only(bottom: 20),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: primary.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isDev ? "DEV" : "DESIGN",
                            style: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.favorite_border, color: textLight),
                      ],
                    ),
                    SizedBox(height: 16),
                    
                    // Title
                    Text(
                      isDev ? "Flutter State Management" : "UI/UX Design",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: textDark,
                      ),
                    ),
                    SizedBox(height: 20),
                    
                    // Info Rows
                    _infoRow(Icons.calendar_today, "12 Mei 2026", Colors.green),
                    SizedBox(height: 12),
                    _infoRow(Icons.location_on, "Lab Komputer 3", Colors.blue),
                    SizedBox(height: 12),
                    _infoRow(Icons.people, "Sisa: 8 slot", Colors.orange),
                    SizedBox(height: 24),
                    
                    // Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "DAFTAR SEKARANG",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _infoRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        SizedBox(width: 12),
        Text(text, style: TextStyle(fontSize: 15, color: Color(0xFF475569))),
      ],
    );
  }
}
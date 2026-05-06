import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshopList = [
    {
      "judul": "Workshop UI/UX Design",
      "tanggal": "10 Mei 2026",
      "lokasi": "Aula Kampus",
      "kuota": "50 Peserta",
    },

    {
      "judul": "Workshop Flutter Dasar",
      "tanggal": "15 Mei 2026",
      "lokasi": "Lab Komputer",
      "kuota": "30 Peserta",
    },

    {
      "judul": "Workshop Web Development",
      "tanggal": "20 Mei 2026",
      "lokasi": "Ruang Seminar",
      "kuota": "40 Peserta",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        title: Text("Workshop Kampus"),
        centerTitle: true,
        elevation: 0,
      ),

      body: Padding(
        padding: EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Daftar Workshop",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 5),

            Text(
              "Pilih workshop yang ingin kamu ikuti",
              style: TextStyle(fontSize: 14, color: Colors.grey[700]),
            ),

            SizedBox(height: 15),

            Expanded(
              child: ListView.builder(
                itemCount: workshopList.length,

                itemBuilder: (context, index) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 15),

                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),

                      elevation: 5,

                      child: Padding(
                        padding: EdgeInsets.all(16),

                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 25,
                                  backgroundColor: Colors.blue,

                                  child: Icon(
                                    Icons.school,
                                    color: Colors.white,
                                  ),
                                ),

                                SizedBox(width: 12),

                                Expanded(
                                  child: Text(
                                    workshopList[index]['judul']!,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 15),

                            Row(
                              children: [
                                Icon(Icons.calendar_today, color: Colors.blue),

                                SizedBox(width: 8),

                                Text(
                                  workshopList[index]['tanggal']!,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),

                            SizedBox(height: 10),

                            Row(
                              children: [
                                Icon(Icons.location_on, color: Colors.red),

                                SizedBox(width: 8),

                                Text(
                                  workshopList[index]['lokasi']!,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),

                            SizedBox(height: 10),

                            Row(
                              children: [
                                Icon(Icons.people, color: Colors.green),

                                SizedBox(width: 8),

                                Text(
                                  workshopList[index]['kuota']!,
                                  style: TextStyle(fontSize: 16),
                                ),
                              ],
                            ),

                            SizedBox(height: 20),

                            SizedBox(
                              width: double.infinity,

                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  padding: EdgeInsets.symmetric(vertical: 14),

                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),

                                onPressed: () {},

                                child: Text(
                                  "Daftar Sekarang",
                                  style: TextStyle(fontSize: 16),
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
            ),
          ],
        ),
      ),
    );
  }
}

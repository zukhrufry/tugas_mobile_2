import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CatatanPage(),
    );
  }
}

class CatatanPage extends StatefulWidget {
  @override
  _CatatanPageState createState() => _CatatanPageState();
}

class _CatatanPageState extends State<CatatanPage> {
  List<Map<String, String>> daftarTugas = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Catatan Tugas Kuliah'),
        backgroundColor: Colors.blue,
      ),

      body: daftarTugas.isEmpty
          ? Center(child: Text('Belum ada tugas'))
          : ListView.builder(
        itemCount: daftarTugas.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.book),
              title: Text(daftarTugas[index]['judul']!),
              subtitle: Text(
                'Deadline: ${daftarTugas[index]['deadline']}',
              ),
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TambahTugasPage(),
            ),
          );

          if (hasil != null) {
            setState(() {
              daftarTugas.add(hasil);
            });
          }
        },
      ),
    );
  }
}

class TambahTugasPage extends StatefulWidget {
  @override
  _TambahTugasPageState createState() => _TambahTugasPageState();
}

class _TambahTugasPageState extends State<TambahTugasPage> {
  final TextEditingController judulController = TextEditingController();
  String deadline = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tambah Tugas'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: judulController,
              decoration: InputDecoration(
                labelText: 'Nama Tugas',
              ),
            ),

            SizedBox(height: 20),

            Text(
              deadline.isEmpty
                  ? 'Deadline belum dipilih'
                  : 'Deadline: $deadline',
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {
                DateTime? pickedDate = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2020),
                  lastDate: DateTime(2030),
                );

                if (pickedDate != null) {
                  setState(() {
                    deadline =
                    '${pickedDate.day}-${pickedDate.month}-${pickedDate.year}';
                  });
                }
              },
              child: Text('Pilih Deadline'),
            ),

            SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, {
                    'judul': judulController.text,
                    'deadline': deadline,
                  });
                },
                child: Text('Simpan'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

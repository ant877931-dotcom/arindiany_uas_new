import 'package:flutter/material.dart';
import 'package:uas_arindiany/widgets/drawer_widget.dart';


class InfoBangkaPage extends StatelessWidget {
  const InfoBangkaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4, 
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          title: const Text(
            'Informasi Kebudayaan Bangka Belitung',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF0083B0).withOpacity(0.9),
          centerTitle: true,
          elevation: 4,
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(text: 'Geografis'),
              Tab(text: 'Tradisi'),
              Tab(text: 'Wisata'),
              Tab(text: 'Hasil Daerah'),
            ],
          ),
        ),
        drawer: const DrawerWidget(),
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset(
                'assets/images/background.jpg',
                fit: BoxFit.cover,
              ),
            ),
            SafeArea(
              child: TabBarView(
                children: [
                  // Tab 1
                  _buildCenteredCard(
                    const InfoCard(
                      title: 'Letak Geografis',
                      imagePath: 'assets/images/peta_babel.png',
                      content:
                          'Provinsi Kepulauan Bangka Belitung terletak di bagian timur Pulau Sumatra, di antara Selat Bangka dan Laut Natuna. Provinsi ini terdiri dari dua pulau utama, yaitu Pulau Bangka dan Pulau Belitung, serta beberapa pulau kecil di sekitarnya.',
                    ),
                  ),
                  // Tab 2
                  _buildCenteredCard(
                    const InfoCard(
                      title: 'Adat dan Tradisi',
                      imagePath: 'assets/images/upacara_adat.jpg',
                      content:
                          'Kehidupan masyarakat Bangka Belitung sangat kental dengan nilai kebersamaan dan gotong royong. Salah satu tradisi yang masih dilestarikan adalah Nganggung, yaitu makan bersama dengan membawa dulang berisi makanan khas ke masjid atau balai desa, sebagai wujud syukur dan kebersamaan warga.Selain itu, ada juga tradisi Rebo Kasan yang dilaksanakan setiap Rabu terakhir bulan Safar sebagai bentuk doa menolak bala dan menjaga keselamatan kampung. Tradisi ini diiringi doa bersama, musik hadrah, serta penyajian makanan tradisional khas daerah.',
                    ),
                  ),
                  // Tab 3
                  _buildCenteredCard(
                    const InfoCard(
                      title: 'Wisata Alam',
                      imagePath: 'assets/images/wisata_bangka.jpg',
                      content:
                          'Bangka Belitung dikenal memiliki keindahan alam yang memukau, terutama pantai-pantainya yang eksotis dan masih alami. Pantai seperti Tanjung Tinggi, Tanjung Kelayang, dan Parai Tenggiri menjadi ikon wisata utama dengan pasir putih halus dan batu granit raksasa yang unik.Selain pantai, terdapat juga destinasi menarik seperti Pulau Lengkuas dengan mercusuar peninggalan Belanda, serta Danau Kaolin yang memiliki warna air biru toska mempesona.',
                    ),
                  ),
                  // Tab 4
                  _buildCenteredCard(
                    const InfoCard(
                      title: 'Hasil Daerah',
                      imagePath: 'assets/images/hasil.jpg',
                      content:
                          'Bangka Belitung dikenal sebagai wilayah yang memiliki kekayaan alam serta kerajinan tradisional yang unik. Lada putih yang dikenal dengan sebutan “Muntok White Pepper” telah menjadi salah satu komoditas yang terkenal di seluruh dunia berkat aroma yang kuat dan rasa yang khas.Dari laut, ikan tenggiri segar diolah menjadi beragam hidangan enak seperti otak-otak dan kerupuk ikan yang menjadi kebanggaan kuliner lokal.',
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget bantu agar card di tengah
  Widget _buildCenteredCard(Widget card) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(child: card),
    );
  }
}

// Kartu Informasi
class InfoCard extends StatefulWidget {
  final String title;
  final String content;
  final String imagePath;

  const InfoCard({
    super.key,
    required this.title,
    required this.content,
    required this.imagePath,
  });

  @override
  State<InfoCard> createState() => _InfoCardState();
}

class _InfoCardState extends State<InfoCard> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 340,
      margin: const EdgeInsets.symmetric(vertical: 12),
      child: Card(
        color: Colors.white.withOpacity(0.9),
        elevation: 5,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  widget.imagePath,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                widget.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF006994),
                ),
              ),
              const SizedBox(height: 8),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                child: Text(
                  widget.content,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    fontSize: 14.5,
                    color: Colors.black87,
                    height: 1.5,
                  ),
                  maxLines: isExpanded ? null : 4,
                  overflow: isExpanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 8),
              GestureDetector(
                onTap: () {
                  setState(() {
                    isExpanded = !isExpanded;
                  });
                },
                child: Text(
                  isExpanded ? 'Tutup' : 'Baca Selengkapnya',
                  style: const TextStyle(
                    color: Color(0xFF0083B0),
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Halaman Form Saran & Kritik
class FormSaranPage extends StatefulWidget {
  const FormSaranPage({super.key});

  @override
  State<FormSaranPage> createState() => _FormSaranPageState();
}

class _FormSaranPageState extends State<FormSaranPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _pesanController = TextEditingController();

  void _kirimForm() {
    if (_formKey.currentState!.validate()) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: const Text('Data Terkirim'),
          content: Text(
            'Nama: ${_namaController.text.trim()}\n'
            'Email: ${_emailController.text.trim()}\n'
            'Pesan: ${_pesanController.text.trim()}',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);

                _formKey.currentState!.reset();
                _namaController.clear();
                _emailController.clear();
                _pesanController.clear();
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Saran & Kritik'),
        backgroundColor: const Color(0xFF0083B0),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _namaController,
                decoration: const InputDecoration(
                  labelText: 'Nama',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Email tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _pesanController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Pesan / Saran',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Pesan tidak boleh kosong' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0083B0),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                ),
                onPressed: _kirimForm,
                icon: const Icon(Icons.send),
                label: const Text('Kirim'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
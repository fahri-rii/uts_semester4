import 'package:flutter/material.dart';

class RadiobuttonPage extends StatefulWidget {
  const RadiobuttonPage({super.key});

  @override
  State<RadiobuttonPage> createState() => _RadiobuttonPageState();
}

class _RadiobuttonPageState extends State<RadiobuttonPage> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _umurController = TextEditingController();

  String? _selectedGender;
  String? _selectedWorkType;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  final List<Map<String, dynamic>> _workTypeOptions = [
    {'value': 'Full Time', 'subtitle': 'Bekerja 40 jam/minggu', 'icon': Icons.work, 'color': Color(0xFF00897B)},
    {'value': 'Part Time', 'subtitle': 'Bekerja < 40 jam/minggu', 'icon': Icons.access_time, 'color': Color(0xFF0F288D1)},
    {'value': 'Freelance', 'subtitle': 'Pekerja lepas', 'icon': Icons.laptop, 'color': Color(0xFFF7B1FA2)},
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    _namaController.dispose();
    _umurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        title: const Text(
          'Form dengan RadioButton',
          style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.3, fontSize: 18),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Section: Data Diri
                _buildModernSection('Data Diri', Icons.person_outline, [
                  _buildModernTextField(
                    controller: _namaController,
                    label: 'Nama Lengkap',
                    hint: 'Masukkan nama lengkap Anda',
                    icon: Icons.person_outline,
                    validator: (value) => (value == null || value.isEmpty) ? 'Nama tidak boleh kosong' : null,
                  ),
                  const SizedBox(height: 20),
                  _buildModernTextField(
                    controller: _umurController,
                    label: 'Umur',
                    hint: 'Masukkan umur Anda',
                    icon: Icons.cake_outlined,
                    keyboardType: TextInputType.number,
                    validator: (value) => (value == null || value.isEmpty) ? 'Umur tidak boleh kosong' : null,
                  ),
                ]),

                const SizedBox(height: 24),

                // Section: Jenis Kelamin (Radio Horizontal/Custom)
                _buildModernSection('Jenis Kelamin', Icons.people_outline, [
                  Row(
                    children: [
                      _buildGenderOption('Laki-laki', Icons.male, const Color(0xFF2196F3)),
                      const SizedBox(width: 12),
                      _buildGenderOption('Perempuan', Icons.female, const Color(0xFFE91E63)),
                    ],
                  ),
                ]),

                const SizedBox(height: 24),

                // Section: Tipe Pekerjaan (RadioListTile)
                _buildModernSection('Tipe Pekerjaan', Icons.business_center_outlined, 
                  _workTypeOptions.map((work) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: RadioListTile<String>(
                      title: Text(work['value'], style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(work['subtitle']),
                      value: work['value'],
                      groupValue: _selectedWorkType,
                      activeColor: work['color'],
                      onChanged: (value) => setState(() => _selectedWorkType = value),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      tileColor: Colors.white,
                    ),
                  )).toList()
                ),

                const SizedBox(height: 32),

                // Tombol Simpan
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton.icon(
                    onPressed: _submitForm,
                    icon: const Icon(Icons.save),
                    label: const Text('Simpan Data', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00695C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Widget untuk pilihan Gender (Custom Radio)
  Widget _buildGenderOption(String label, IconData icon, Color color) {
    bool isSelected = _selectedGender == label;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _selectedGender = label),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? color : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? color : Colors.grey.shade300),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: isSelected ? Colors.white : color),
              const SizedBox(width: 8),
              Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildModernSection(String title, IconData icon, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF00695C)),
            const SizedBox(width: 8),
            Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF2C3E50))),
          ],
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildModernTextField({required TextEditingController controller, required String label, required String hint, required IconData icon, TextInputType keyboardType = TextInputType.text, required String? Function(String?) validator}) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: const Color(0xFF00897B)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (_selectedGender == null || _selectedWorkType == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Harap lengkapi semua pilihan radio!'), backgroundColor: Colors.red),
        );
        return;
      }
      // Pendaftaran Berhasil
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Pendaftaran Berhasil!'),
          content: Text('Nama: ${_namaController.text}\nGender: $_selectedGender\nPekerjaan: $_selectedWorkType'),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        ),
      );
    }
  }
}
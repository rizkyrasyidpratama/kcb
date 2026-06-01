import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/simple_page.dart';

class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();
  final _locationController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    final ticket = await SmartVillageBackend.instance.submitComplaint(
      title: _titleController.text,
      body: _bodyController.text,
      location: _locationController.text,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);
    showAppSnack(context, 'Pengaduan terkirim. Nomor tiket: $ticket');
    _titleController.clear();
    _bodyController.clear();
    _locationController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Pengaduan Masyarakat',
      children: [
        TextField(
          controller: _titleController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.title),
            labelText: 'Judul Pengaduan',
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _bodyController,
          maxLines: 5,
          decoration: const InputDecoration(
            labelText: 'Isi Pengaduan',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _locationController,
          decoration: const InputDecoration(
            prefixIcon: Icon(Icons.place_outlined),
            labelText: 'Lokasi Kejadian',
          ),
        ),
        const SizedBox(height: 18),
        FilledButton.icon(
          onPressed: _isLoading ? null : _submit,
          icon: const Icon(Icons.campaign_outlined),
          label: Text(_isLoading ? 'Mengirim...' : 'Kirim Pengaduan'),
        ),
      ],
    );
  }
}

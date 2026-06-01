import 'package:flutter/material.dart';

import 'package:smart_village_backend/services/smart_village_backend.dart';
import '../../widgets/app_snack.dart';
import '../../widgets/info_card.dart';
import '../../widgets/simple_page.dart';

class SurveyScreen extends StatefulWidget {
  const SurveyScreen({super.key});

  @override
  State<SurveyScreen> createState() => _SurveyScreenState();
}

class _SurveyScreenState extends State<SurveyScreen> {
  final _feedbackController = TextEditingController();
  double _rating = 4;
  bool _isLoading = false;

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() => _isLoading = true);
    await SmartVillageBackend.instance.submitSurvey(
      rating: _rating,
      feedback: _feedbackController.text,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);
    showAppSnack(context, 'Terima kasih, survey layanan sudah dikirim.');
    _feedbackController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return SimplePage(
      title: 'Survey Layanan',
      children: [
        const InfoCard(
          title: 'Nilai Pelayanan Desa',
          description: 'Bantu desa meningkatkan kualitas layanan publik.',
          icon: Icons.rate_review_outlined,
        ),
        const SizedBox(height: 12),
        Text('Kepuasan layanan administrasi: ${_rating.toStringAsFixed(0)}'),
        Slider(
          value: _rating,
          min: 1,
          max: 5,
          divisions: 4,
          label: _rating.toStringAsFixed(0),
          onChanged: (value) => setState(() => _rating = value),
        ),
        TextField(
          controller: _feedbackController,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Saran dan masukan',
            alignLabelWithHint: true,
          ),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: _isLoading ? null : _submit,
          icon: const Icon(Icons.send_outlined),
          label: Text(_isLoading ? 'Mengirim...' : 'Kirim Survey'),
        ),
      ],
    );
  }
}

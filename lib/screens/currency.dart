import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class CurrencyScreen extends StatefulWidget {
  const CurrencyScreen({super.key});

  @override
  State<CurrencyScreen> createState() => _CurrencyScreenState();
}

class _CurrencyScreenState extends State<CurrencyScreen> {
  final dateCtrl = TextEditingController();
  final codeCtrl = TextEditingController();
  List currencies = [];
  bool loading = false;
  String? error;

  Future<void> fetchRates() async {
    final date = dateCtrl.text.trim();
    final code = codeCtrl.text.trim().isEmpty ? 'all' : codeCtrl.text.trim();
    final url = date.isEmpty
        ? 'https://cbu.uz/ru/arkhiv-kursov-valyut/json/'
        : 'https://cbu.uz/ru/arkhiv-kursov-valyut/json/$code/$date/';

    setState(() {
      loading = true;
      error = null;
      currencies.clear();
    });

    try {
      final res = await http.get(Uri.parse(url));
      if (res.statusCode == 200) {
        currencies = jsonDecode(res.body);
      } else {
        error = 'Error: ${res.statusCode}';
      }
    } catch (e) {
      error = e.toString();
    }

    setState(() {
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Currency Rates (CBU.uz)')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: dateCtrl,
              decoration:
                  const InputDecoration(labelText: 'Date (YYYY-MM-DD)'),
            ),
            TextField(
              controller: codeCtrl,
              decoration: const InputDecoration(
                  labelText: 'Currency code (USD, RUB, all)'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: fetchRates, child: const Text('Fetch Rates')),
            const SizedBox(height: 10),
            if (loading) const CircularProgressIndicator(),
            if (error != null)
              Text(error!, style: const TextStyle(color: Colors.red)),
            Expanded(
              child: ListView.builder(
                itemCount: currencies.length,
                itemBuilder: (_, i) {
                  final c = currencies[i];
                  return ListTile(
                    title: Text(
                        '${c['CcyNm_UZ'] ?? c['CcyNm_RU'] ?? c['Ccy']}'),
                    subtitle:
                        Text('Code: ${c['Ccy']}  |  Rate: ${c['Rate']} UZS'),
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

import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Language Translator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const TranslatorHomePage(),
    );
  }
}

/// 🌐 Home Page (Language Selection + Input)
class TranslatorHomePage extends StatefulWidget {
  const TranslatorHomePage({super.key});

  @override
  State<TranslatorHomePage> createState() => _TranslatorHomePageState();
}

class _TranslatorHomePageState extends State<TranslatorHomePage> {
  final TextEditingController _textController = TextEditingController();
  String _fromLang = "English";
  String _toLang = "Spanish";

  final List<String> languages = [
    "English",
    "Spanish",
    "French",
    "German",
    "Hindi",
    "Tamil",
    "Telugu",
    "Chinese",
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Language Translator 🌍"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            const Text(
              "Instant Language Translation",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            /// From Language Dropdown
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Translate From",
                border: OutlineInputBorder(),
              ),
              value: _fromLang,
              items: languages
                  .map((lang) =>
                      DropdownMenuItem(value: lang, child: Text(lang)))
                  .toList(),
              onChanged: (value) => setState(() => _fromLang = value!),
            ),
            const SizedBox(height: 16),

            /// To Language Dropdown
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(
                labelText: "Translate To",
                border: OutlineInputBorder(),
              ),
              value: _toLang,
              items: languages
                  .map((lang) =>
                      DropdownMenuItem(value: lang, child: Text(lang)))
                  .toList(),
              onChanged: (value) => setState(() => _toLang = value!),
            ),
            const SizedBox(height: 20),

            /// Input Text
            TextField(
              controller: _textController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Enter text to translate",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            /// Translate Button
            FilledButton.icon(
              onPressed: () {
                if (_textController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text("Please enter text to translate.")),
                  );
                  return;
                }

                // Navigate to Result Page
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TranslationResultPage(
                      fromLang: _fromLang,
                      toLang: _toLang,
                      originalText: _textController.text,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.translate),
              label: const Text("Translate"),
            ),
          ],
        ),
      ),
    );
  }
}

/// 📄 Result Page (Shows translated text)
class TranslationResultPage extends StatefulWidget {
  final String fromLang;
  final String toLang;
  final String originalText;

  const TranslationResultPage({
    super.key,
    required this.fromLang,
    required this.toLang,
    required this.originalText,
  });

  @override
  State<TranslationResultPage> createState() => _TranslationResultPageState();
}

class _TranslationResultPageState extends State<TranslationResultPage> {
  final TextEditingController _translationController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // For demo, fake translation
    _translationController.text =
        "Translated '${widget.originalText}' from ${widget.fromLang} to ${widget.toLang}.";
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Translation Result"),
        backgroundColor: scheme.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const SizedBox(height: 10),
            Text(
              "From: ${widget.fromLang} → To: ${widget.toLang}",
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.blueAccent),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            /// Original text
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                widget.originalText,
                style: const TextStyle(fontSize: 16),
              ),
            ),
            const SizedBox(height: 20),

            /// Translated Text (Editable)
            TextField(
              controller: _translationController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Translated Text",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            /// Add Another Translation
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.add),
              label: const Text("Add Another Translation"),
            ),
          ],
        ),
      ),
    );
  }
}
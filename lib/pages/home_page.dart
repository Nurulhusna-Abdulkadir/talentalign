import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';
import '../services/ai_service.dart';
import 'dart:typed_data';
import 'package:syncfusion_flutter_pdf/pdf.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController jobController = TextEditingController();

  String aiResult = "";
  bool isLoading = false;

  String selectedResume = "";
  String resumeContent = "";

  Future<void> pickResume() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
      withData: true,
    );

    if (result != null) {
      final file = result.files.single;

      Uint8List? bytes = file.bytes;

      if (bytes == null) {
        setState(() {
          aiResult = "Failed to read file.";
        });
        return;
      }

      // Extract text from PDF
      PdfDocument document = PdfDocument(inputBytes: bytes);
      String text = PdfTextExtractor(document).extractText();
      document.dispose();

      setState(() {
        selectedResume = file.name;
        resumeContent = text;
      });
    }
  }

  Future<void> analyzeWithAI() async {
    if (jobController.text.isEmpty || resumeContent.isEmpty) {
      setState(() {
        aiResult = "Please upload resume and enter job description.";
      });
      return;
    }

    setState(() {
      isLoading = true;
      aiResult = "";
    });

    try {
      final result = await AIService.analyzeJob(
        jobDescription: jobController.text,
        resumeText: resumeContent,
      );

      final match = result["match_percentage"];
      final required = result["required_skills"];
      final missing = result["missing_skills"];
      final summary = result["summary"];

      setState(() {
        aiResult =
            "Match: $match%\n\nRequired Skills:\n${required.join("\n")}\n\nMissing Skills:\n${missing.join("\n")}\n\nSummary:\n$summary";
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        aiResult = "AI Error: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Talentalign AI')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Upload Resume",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: pickResume,
              child: const Text("Select Resume File"),
            ),
            if (selectedResume.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text("Selected: $selectedResume"),
              ),
            const SizedBox(height: 30),
            const Text(
              "Paste Job Description",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: jobController,
              maxLines: 5,
              decoration: const InputDecoration(border: OutlineInputBorder()),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: analyzeWithAI,
              child: const Text("Analyze with AI"),
            ),
            const SizedBox(height: 20),
            if (isLoading) const CircularProgressIndicator(),
            if (aiResult.isNotEmpty)
              Expanded(child: SingleChildScrollView(child: Text(aiResult))),
          ],
        ),
      ),
    );
  }
}

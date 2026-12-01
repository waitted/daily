import 'dart:math';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const DailyApp());

const _paper = Color(0xFFFFF7EC);
const _pink = Color(0xFFFFD6E0);
const _mint = Color(0xFFC9E4DE);
const _yellow = Color(0xFFFFF1B8);

class WordEntry {
  const WordEntry(this.word, this.def, this.forms, this.ex);
  final String word;
  final String def;
  final String forms;
  final String ex;
}

const _frenchWords = [
  WordEntry(
      'flâner',
      'to stroll around slowly and aimlessly, for pleasure',
      'je flâne · tu flânes · il/elle flâne · nous flânons · vous flânez · ils/elles flânent',
      "J'aime flâner le long de la Seine le dimanche."),
  WordEntry(
      'tutoyer',
      "to address someone with the informal 'tu' instead of the formal 'vous'",
      'je tutoie · tu tutoies · il/elle tutoie · nous tutoyons · vous tutoyez · ils/elles tutoient',
      'Entre amis, on se tutoie.'),
  WordEntry(
      'éblouir',
      'to dazzle, to blind with light or beauty',
      "j'éblouis · tu éblouis · il/elle éblouit · nous éblouissons · vous éblouissez · ils/elles éblouissent",
      'Le soleil éblouit la neige fraîche.'),
];

String _wikiSearch(String word) =>
    'https://en.wikipedia.org/wiki/Special:Search?search=${Uri.encodeComponent(word)}';

class DailyApp extends StatelessWidget {
  const DailyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'daily',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: _paper,
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const _Label('daily'),
            _card(context,
                emoji: '🇫🇷',
                title: 'French',
                preview: _frenchWords[Random().nextInt(_frenchWords.length)].word,
                color: _pink,
                detail: () => FrenchDetail(
                    word: _frenchWords[Random().nextInt(_frenchWords.length)])),
            _card(context,
                emoji: '🖼️',
                title: 'Art',
                preview: 'Girl with a Pearl Earring',
                color: _mint,
                detail: () => const ArtDetail()),
            const SizedBox(height: 16),
            const _Label('weekly'),
            _card(context,
                emoji: '📖',
                title: 'Book',
                preview: 'The Little Prince',
                color: _yellow,
                detail: () => const BookDetail()),
          ],
        ),
      ),
    );
  }

  Widget _card(BuildContext context,
      {required String emoji,
      required String title,
      required String preview,
      required Color color,
      required WidgetBuilder detail}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: Colors.black, width: 3),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () =>
              Navigator.push(context, MaterialPageRoute(builder: detail)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$emoji ${title.toUpperCase()}',
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5)),
                const SizedBox(height: 8),
                Text(preview,
                    style: const TextStyle(
                        fontSize: 30, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: Text(text,
            style: const TextStyle(
                fontSize: 20,
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _DetailScaffold extends StatelessWidget {
  const _DetailScaffold({required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _paper,
      appBar: AppBar(title: Text(title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.black, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ),
    );
  }
}

Widget _wikiButton(String url) {
  return TextButton(
    onPressed: () => launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication),
    child: const Text('Wikipedia',
        style: TextStyle(
            fontWeight: FontWeight.bold, decoration: TextDecoration.underline)),
  );
}

class FrenchDetail extends StatelessWidget {
  const FrenchDetail({super.key, required this.word});
  final WordEntry word;

  @override
  Widget build(BuildContext context) {
    return _DetailScaffold(title: word.word, children: [
      Text(word.def, style: const TextStyle(fontSize: 17)),
      const SizedBox(height: 16),
      const Text('Conjugation',
          style: TextStyle(fontWeight: FontWeight.bold)),
      Text(word.forms),
      const SizedBox(height: 16),
      const Text('Example', style: TextStyle(fontWeight: FontWeight.bold)),
      Text(word.ex, style: const TextStyle(fontStyle: FontStyle.italic)),
      _wikiButton(_wikiSearch(word.word)),
    ]);
  }
}

class ArtDetail extends StatelessWidget {
  const ArtDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return _DetailScaffold(title: 'Girl with a Pearl Earring', children: [
      Image.network(
        'https://commons.wikimedia.org/wiki/Special:FilePath/Meisje_met_de_parel.jpg?width=800',
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image, size: 120),
      ),
      const SizedBox(height: 16),
      const Text(
        'Johannes Vermeer, c. 1665. Known as the "Mona Lisa of the North", '
        'it shows a girl glancing over her shoulder, wearing an exotic turban '
        'and a large pearl earring. Not a commissioned portrait — a tronie, '
        'a study of a face and costume.',
        style: TextStyle(fontSize: 17),
      ),
      _wikiButton('https://en.wikipedia.org/wiki/Girl_with_a_Pearl_Earring'),
    ]);
  }
}

class BookDetail extends StatelessWidget {
  const BookDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return _DetailScaffold(title: 'The Little Prince', children: [
      const Text(
        'A pilot stranded in the desert meets a small prince from asteroid '
        'B-612. A short fable about what matters, written for grown-ups who '
        'used to be children.',
        style: TextStyle(fontSize: 17),
      ),
      const SizedBox(height: 16),
      const Text('Author', style: TextStyle(fontWeight: FontWeight.bold)),
      const Text('Antoine de Saint-Exupéry (1943)'),
      const SizedBox(height: 16),
      const Text('Quote', style: TextStyle(fontWeight: FontWeight.bold)),
      const Text(
        '“One sees clearly only with the heart. What is essential is '
        'invisible to the eye.”',
        style: TextStyle(fontStyle: FontStyle.italic),
      ),
      _wikiButton('https://en.wikipedia.org/wiki/The_Little_Prince'),
    ]);
  }
}

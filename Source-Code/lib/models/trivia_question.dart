enum TriviaDifficulty {
  easy('Easy', 'எளிமை'),
  medium('Medium', 'நடுத்தரம்'),
  hard('Hard', 'கடினம்');

  final String label;
  final String labelTa;

  const TriviaDifficulty(this.label, this.labelTa);
}

class TriviaQuestion {
  final String id;
  final String topic;
  final TriviaDifficulty difficulty;
  final String question;
  final String questionTa;
  final List<String> options;
  final List<String> optionsTa;
  final int correctIndex;
  final String explanation;
  final String explanationTa;
  final String imageUrl;

  const TriviaQuestion({
    required this.id,
    required this.topic,
    required this.difficulty,
    required this.question,
    required this.questionTa,
    required this.options,
    required this.optionsTa,
    required this.correctIndex,
    required this.explanation,
    required this.explanationTa,
    this.imageUrl = 'https://images.unsplash.com/photo-1524492412937-b28074a5d7da?auto=format&fit=crop&w=600&q=80',
  });
}

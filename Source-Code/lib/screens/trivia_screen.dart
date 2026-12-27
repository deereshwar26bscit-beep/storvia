import 'package:flutter/material.dart';
import '../data/trivia_seed.dart';
import '../models/trivia_question.dart';
import '../widgets/heritage_photo.dart';

class TriviaScreen extends StatefulWidget {
  const TriviaScreen({super.key});

  @override
  State<TriviaScreen> createState() => _TriviaScreenState();
}

class _TriviaScreenState extends State<TriviaScreen> {
  TriviaDifficulty? _difficultyFilter;
  bool _dailyMode = false;
  bool _isTamil = false;
  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  int _streak = 0;
  int _bestStreak = 0;
  int _answeredCount = 0;

  List<TriviaQuestion> get _activeQuestions {
    if (_dailyMode) {
      return TriviaSeed.questions.take(10).toList();
    }
    if (_difficultyFilter == null) {
      return TriviaSeed.questions;
    }
    return TriviaSeed.questions
        .where((q) => q.difficulty == _difficultyFilter)
        .toList();
  }

  void _selectOption(int index, TriviaQuestion q) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      _answeredCount++;
      if (index == q.correctIndex) {
        _score += 10;
        _streak++;
        if (_streak > _bestStreak) _bestStreak = _streak;
      } else {
        _streak = 0;
      }
    });
  }

  void _nextQuestion(int total) {
    setState(() {
      _selectedOption = null;
      _currentIndex = (_currentIndex + 1) % total;
    });
  }

  void _resetQuiz() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _streak = 0;
      _answeredCount = 0;
    });
  }

  List<String> get _earnedBadges {
    final badges = <String>[];
    if (_answeredCount >= 1) badges.add(_isTamil ? 'முதல் அடி' : 'First Step');
    if (_bestStreak >= 3) badges.add(_isTamil ? 'தொடர் வெற்றி' : 'Streak 3+');
    if (_score >= 50) badges.add(_isTamil ? 'பண்பாட்டு அறிஞர்' : 'Heritage Scholar');
    if (_score >= 100) badges.add(_isTamil ? 'வினாடி வினா மன்னர்' : 'Quiz Master');
    return badges;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final questions = _activeQuestions;
    final safeIndex = _currentIndex % questions.length;
    final q = questions[safeIndex];
    final options = _isTamil ? q.optionsTa : q.options;

    return Scaffold(
      appBar: AppBar(
        title: Text(_isTamil ? 'பண்பாட்டு வினாடி வினா' : 'Cultural Trivia'),
        actions: [
          TextButton.icon(
            onPressed: () => setState(() => _isTamil = !_isTamil),
            icon: const Icon(Icons.translate_rounded, size: 18),
            label: Text(_isTamil ? 'EN' : 'தமிழ்'),
          ),
          IconButton(
            tooltip: _isTamil ? 'மீண்டும் தொடங்கு' : 'Reset Quiz',
            onPressed: _resetQuiz,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          // Score & Streak Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B2A4A), Color(0xFF2B4570)],
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatPill(
                  label: _isTamil ? 'மதிப்பெண்' : 'Score',
                  value: '$_score',
                  icon: Icons.stars_rounded,
                ),
                _StatPill(
                  label: _isTamil ? 'தொடர்ச்சி' : 'Streak',
                  value: '$_streak',
                  icon: Icons.local_fire_department_rounded,
                ),
                _StatPill(
                  label: _isTamil ? 'வினாக்கள்' : 'Total',
                  value: '${questions.length}',
                  icon: Icons.quiz_rounded,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Mode & Difficulty Filters
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  selected: _dailyMode,
                  label: Text(_isTamil ? 'தினசரி வினாக்கள் (10)' : 'Daily Trivia (10)'),
                  onSelected: (v) => setState(() {
                    _dailyMode = v;
                    _currentIndex = 0;
                    _selectedOption = null;
                  }),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  selected: !_dailyMode && _difficultyFilter == null,
                  label: Text(_isTamil ? 'அனைத்தும்' : 'All'),
                  onSelected: (_) => setState(() {
                    _dailyMode = false;
                    _difficultyFilter = null;
                    _currentIndex = 0;
                    _selectedOption = null;
                  }),
                ),
                for (final diff in TriviaDifficulty.values) ...[
                  const SizedBox(width: 8),
                  FilterChip(
                    selected: !_dailyMode && _difficultyFilter == diff,
                    label: Text(_isTamil ? diff.labelTa : diff.label),
                    onSelected: (_) => setState(() {
                      _dailyMode = false;
                      _difficultyFilter = diff;
                      _currentIndex = 0;
                      _selectedOption = null;
                    }),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Progress Bar
          LinearProgressIndicator(
            value: (safeIndex + 1) / questions.length,
            minHeight: 6,
            borderRadius: BorderRadius.circular(6),
          ),
          const SizedBox(height: 6),
          Text(
            '${_isTamil ? 'வினா' : 'Question'} ${safeIndex + 1} / ${questions.length} • ${q.topic}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),

          // Question Card
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HeritagePhoto(
                    imageUrl: q.imageUrl,
                    height: 140,
                    width: double.infinity,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    _isTamil ? q.questionTa : q.question,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (var i = 0; i < options.length; i++) ...[
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            alignment: Alignment.centerLeft,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
                            backgroundColor: _selectedOption == null
                                ? null
                                : i == q.correctIndex
                                    ? Colors.green.withValues(alpha: 0.14)
                                    : i == _selectedOption
                                        ? Colors.red.withValues(alpha: 0.14)
                                        : null,
                            side: BorderSide(
                              color: _selectedOption == null
                                  ? theme.colorScheme.outlineVariant
                                  : i == q.correctIndex
                                      ? Colors.green
                                      : i == _selectedOption
                                          ? Colors.red
                                          : theme.colorScheme.outlineVariant,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () => _selectOption(i, q),
                          child: Text(
                            options[i],
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (_selectedOption != null) ...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4AF37).withValues(alpha: 0.14),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _isTamil ? q.explanationTa : q.explanation,
                        style: theme.textTheme.bodyMedium?.copyWith(height: 1.4),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed: () => _nextQuestion(questions.length),
                        icon: const Icon(Icons.arrow_forward_rounded),
                        label: Text(_isTamil ? 'அடுத்த வினா' : 'Next Question'),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),

          if (_earnedBadges.isNotEmpty) ...[
            const SizedBox(height: 18),
            Text(
              _isTamil ? 'சாதனைகள் & பதக்கங்கள்' : 'Achievements & Badges',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final badge in _earnedBadges)
                  Chip(
                    avatar: const Icon(
                      Icons.military_tech_rounded,
                      size: 18,
                      color: Color(0xFFD4AF37),
                    ),
                    label: Text(badge),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatPill extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _StatPill({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFFD4AF37), size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.8),
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

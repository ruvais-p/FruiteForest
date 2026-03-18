import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:fruiteforest/common/widget/textfield_widget.dart';
import 'package:fruiteforest/feature/auth/presentation/widgets/bottom_button_auth_widget.dart';
import 'package:fruiteforest/common/theme/colors/colors.dart';

class FeedBackPage extends StatefulWidget {
  const FeedBackPage({super.key});

  @override
  State<FeedBackPage> createState() => _FeedBackPageState();
}

class _FeedBackPageState extends State<FeedBackPage> {
  final _formKey = GlobalKey<FormState>();
  final _feedbackController = TextEditingController();

  bool _isLoading = false;
  bool _submitted = false;
  int _selectedRating = 0; // 1–5 emoji stars, 0 = none selected

  static const int _maxChars = 500;

  static const List<_EmojiRating> _ratings = [
    _EmojiRating(emoji: '😡', label: 'Terrible', value: 1),
    _EmojiRating(emoji: '😕', label: 'Bad', value: 2),
    _EmojiRating(emoji: '😐', label: 'Okay', value: 3),
    _EmojiRating(emoji: '😊', label: 'Good', value: 4),
    _EmojiRating(emoji: '🤩', label: 'Amazing', value: 5),
  ];

  @override
  void dispose() {
    _feedbackController.dispose();
    super.dispose();
  }

  Future<void> _submitFeedback() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedRating == 0) {
      _showSnack('Please select a rating before submitting.', isError: true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      final ratingLabel = _ratings
          .firstWhere((r) => r.value == _selectedRating)
          .label;

      final feedbackText =
          '[Rating: $_selectedRating/5 – $ratingLabel]\n${_feedbackController.text.trim()}';

      await Supabase.instance.client.from('feedback').insert({
        'feedback': feedbackText,
      });

      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _submitted = true;
      });
    } on PostgrestException catch (e) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showSnack(e.message, isError: true);
    } catch (_) {
      if (!mounted) return;
      setState(() => _isLoading = false);
      _showSnack('Something went wrong. Please try again.', isError: true);
    }
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.redAccent : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _reset() {
    _feedbackController.clear();
    setState(() {
      _submitted = false;
      _selectedRating = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: Text('Feedback', style: textTheme.displayMedium),
        centerTitle: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: _submitted
          ? _buildSuccessView(textTheme)
          : _buildFormView(textTheme),
    );
  }

  // ── Success Screen ────────────────────────────────────────────────────────
  Widget _buildSuccessView(TextTheme textTheme) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🎉', style: TextStyle(fontSize: 72)),
            const SizedBox(height: 20),
            Text(
              'Thank You!',
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.black,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Text(
              'Your feedback has been submitted successfully.\nWe appreciate you helping us improve FruiteForest.',
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.gray,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            BottomButtonAuthWidget(buttonText: 'Submit Another', onTap: _reset),
          ],
        ),
      ),
    );
  }

  // ── Form ─────────────────────────────────────────────────────────────────
  Widget _buildFormView(TextTheme textTheme) {
    return SafeArea(
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Header card ──────────────────────────────────────
                    _HeaderCard(textTheme: textTheme),
                    const SizedBox(height: 28),

                    // ── Rating label ─────────────────────────────────────
                    Text(
                      'How was your experience?',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Emoji rating row ─────────────────────────────────
                    _buildEmojiRatingRow(textTheme),
                    const SizedBox(height: 28),

                    // ── Feedback label ───────────────────────────────────
                    Text(
                      'Share your thoughts',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Tell us what you liked, what could be better, or any ideas you have.',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.gray,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),

                    // ── Text field ───────────────────────────────────────
                    AppTextField(
                      hintText: 'Write your feedback here...',
                      controller: _feedbackController,
                      keyboardType: TextInputType.multiline,
                      maxLines: 5,
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Feedback cannot be empty.';
                        }
                        if (value.trim().length < 10) {
                          return 'Please write at least 10 characters.';
                        }
                        if (value.trim().length > _maxChars) {
                          return 'Feedback must not exceed $_maxChars characters.';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 8),

                    // ── Character counter ────────────────────────────────
                    _CharCounter(
                      controller: _feedbackController,
                      maxChars: _maxChars,
                      textTheme: textTheme,
                    ),
                    const SizedBox(height: 28),

                    // ── Tips card ────────────────────────────────────────
                    _TipsCard(textTheme: textTheme),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // ── Submit button (sticky bottom) ────────────────────────────
            BottomButtonAuthWidget(
              buttonText: 'Submit Feedback',
              isLoading: _isLoading,
              onTap: _submitFeedback,
            ),
          ],
        ),
      ),
    );
  }

  // ── Emoji rating row ──────────────────────────────────────────────────────
  Widget _buildEmojiRatingRow(TextTheme textTheme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: _ratings.map((r) {
        final isSelected = _selectedRating == r.value;
        return GestureDetector(
          onTap: () => setState(() => _selectedRating = r.value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppColors.yellow.withValues(alpha: 0.9)
                  : AppColors.backgroundColor,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? AppColors.black
                    : AppColors.gray.withValues(alpha: 0.4),
                width: isSelected ? 2 : 1,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: 0.12),
                        offset: const Offset(2, 3),
                        blurRadius: 0,
                      ),
                    ]
                  : [],
            ),
            child: Column(
              children: [
                Text(r.emoji, style: TextStyle(fontSize: isSelected ? 30 : 24)),
                const SizedBox(height: 4),
                Text(
                  r.label,
                  style: textTheme.labelSmall?.copyWith(
                    color: isSelected ? AppColors.black : AppColors.gray,
                    fontWeight: isSelected
                        ? FontWeight.w700
                        : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _HeaderCard extends StatelessWidget {
  final TextTheme textTheme;
  const _HeaderCard({required this.textTheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.yellow.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.black.withValues(alpha: 0.12),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          const Text('🌱', style: TextStyle(fontSize: 36)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Share Your Feedback',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Your feedback helps us grow FruiteForest into a better, greener experience for everyone.',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.gray,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CharCounter extends StatefulWidget {
  final TextEditingController controller;
  final int maxChars;
  final TextTheme textTheme;

  const _CharCounter({
    required this.controller,
    required this.maxChars,
    required this.textTheme,
  });

  @override
  State<_CharCounter> createState() => _CharCounterState();
}

class _CharCounterState extends State<_CharCounter> {
  @override
  void initState() {
    super.initState();
    widget.controller.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.controller.text.length;
    final isNearLimit = count > widget.maxChars * 0.85;
    final isOver = count > widget.maxChars;

    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        '$count / ${widget.maxChars}',
        style: widget.textTheme.bodySmall?.copyWith(
          color: isOver
              ? Colors.redAccent
              : isNearLimit
              ? Colors.orange
              : AppColors.gray,
          fontWeight: isNearLimit ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }
}

class _TipsCard extends StatelessWidget {
  final TextTheme textTheme;
  const _TipsCard({required this.textTheme});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.gray.withValues(alpha: 0.25),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('💡', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(
                'Tips for great feedback',
                style: textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _tip('Be specific about what you liked or disliked.', textTheme),
          _tip(
            'Mention the feature or section you are referring to.',
            textTheme,
          ),
          _tip('Suggest improvements if you have ideas.', textTheme),
          _tip('Keep it constructive and respectful.', textTheme),
        ],
      ),
    );
  }

  Widget _tip(String text, TextTheme textTheme) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '•  ',
            style: textTheme.bodySmall?.copyWith(color: AppColors.gray),
          ),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodySmall?.copyWith(
                color: AppColors.gray,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data model ────────────────────────────────────────────────────────────────
class _EmojiRating {
  final String emoji;
  final String label;
  final int value;
  const _EmojiRating({
    required this.emoji,
    required this.label,
    required this.value,
  });
}

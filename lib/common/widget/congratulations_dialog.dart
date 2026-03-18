import 'dart:math';
import 'package:flutter/material.dart';

// ─── Public API ───────────────────────────────────────────────────────────────

/// Model for each stat chip shown in the dialog.
class StatItem {
  final IconData icon;
  final String label;
  final Color color;
  const StatItem({
    required this.icon,
    required this.label,
    required this.color,
  });
}

/// Shows the congratulations dialog.
void showCongratulationsDialog({
  required BuildContext context,
  String title = 'Congratulations!',
  String message = 'You have successfully completed a session.',
  List<StatItem> stats = const [],
  String buttonLabel = "Awesome, Let's Go!",
  VoidCallback? onDismiss,
  String emoji = '🏆',
}) {
  showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.black.withOpacity(0.75),
    transitionDuration: const Duration(milliseconds: 600),
    transitionBuilder: (ctx, anim, secondAnim, child) {
      final curve = CurvedAnimation(parent: anim, curve: Curves.elasticOut);
      return ScaleTransition(
        scale: curve,
        child: FadeTransition(opacity: anim, child: child),
      );
    },
    pageBuilder: (ctx, _, __) => CongratulationsDialog(
      title: title,
      message: message,
      stats: stats,
      buttonLabel: buttonLabel,
      onDismiss: onDismiss,
      emoji: emoji,
    ),
  );
}

// ─── Particle Model ──────────────────────────────────────────────────────────
class _Particle {
  late double x, y, vx, vy, size, opacity;
  late Color color;
  late double rotation, rotationSpeed;

  static final _rng = Random();
  static const _palette = [
    Color(0xFFFFD700),
    Color(0xFFFF6B9D),
    Color(0xFF00E5FF),
    Color(0xFFB14EFF),
    Color(0xFF00FF87),
    Color(0xFFFF9A3C),
  ];

  _Particle() {
    x = _rng.nextDouble();
    y = _rng.nextDouble() * 0.4;
    vx = (_rng.nextDouble() - 0.5) * 0.003;
    vy = _rng.nextDouble() * 0.004 + 0.002;
    size = _rng.nextDouble() * 7 + 3;
    opacity = _rng.nextDouble() * 0.7 + 0.3;
    color = _palette[_rng.nextInt(_palette.length)];
    rotation = _rng.nextDouble() * pi * 2;
    rotationSpeed = (_rng.nextDouble() - 0.5) * 0.15;
  }

  void update() {
    x += vx;
    y += vy;
    rotation += rotationSpeed;
    if (y > 1.1) {
      y = -0.05;
      x = _rng.nextDouble();
    }
  }
}

// ─── Particle Painter ────────────────────────────────────────────────────────
class _ParticlePainter extends CustomPainter {
  final List<_Particle> particles;
  _ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in particles) {
      final paint = Paint()..color = p.color.withOpacity(p.opacity);
      canvas.save();
      canvas.translate(p.x * size.width, p.y * size.height);
      canvas.rotate(p.rotation);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: p.size,
          height: p.size * 0.5,
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ParticlePainter old) => true;
}

// ─── CongratulationsDialog Widget ────────────────────────────────────────────
class CongratulationsDialog extends StatefulWidget {
  final String title;
  final String message;
  final List<StatItem> stats;
  final String buttonLabel;
  final VoidCallback? onDismiss;
  final String emoji;

  const CongratulationsDialog({
    super.key,
    required this.title,
    required this.message,
    required this.stats,
    required this.buttonLabel,
    this.onDismiss,
    this.emoji = '🏆',
  });

  @override
  State<CongratulationsDialog> createState() => _CongratulationsDialogState();
}

class _CongratulationsDialogState extends State<CongratulationsDialog>
    with TickerProviderStateMixin {
  late AnimationController _particleCtrl;
  late AnimationController _pulseCtrl;
  late AnimationController _staggerCtrl;
  late List<_Particle> _particles;

  late Animation<double> _emojiScale;
  late Animation<double> _titleFade;
  late Animation<Offset> _titleSlide;
  late Animation<double> _bodyFade;
  late Animation<Offset> _bodySlide;
  late Animation<double> _btnFade;
  late Animation<double> _pulse;
  late Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _particles = List.generate(40, (_) => _Particle());

    _particleCtrl =
        AnimationController(vsync: this, duration: const Duration(seconds: 1))
          ..addListener(() {
            for (final p in _particles) p.update();
            setState(() {});
          })
          ..repeat();

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _staggerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..forward();

    _pulse = Tween<double>(
      begin: 1.0,
      end: 1.08,
    ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _shimmer = Tween<double>(
      begin: -1.5,
      end: 1.5,
    ).animate(CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    _emojiScale = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _staggerCtrl,
        curve: const Interval(0.0, 0.5, curve: Curves.elasticOut),
      ),
    );
    _titleFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _staggerCtrl,
        curve: const Interval(0.3, 0.6, curve: Curves.easeOut),
      ),
    );
    _titleSlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _staggerCtrl,
            curve: const Interval(0.3, 0.6, curve: Curves.easeOut),
          ),
        );
    _bodyFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _staggerCtrl,
        curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
      ),
    );
    _bodySlide = Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _staggerCtrl,
            curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
          ),
        );
    _btnFade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _staggerCtrl,
        curve: const Interval(0.7, 1.0, curve: Curves.easeOut),
      ),
    );
  }

  @override
  void dispose() {
    _particleCtrl.dispose();
    _pulseCtrl.dispose();
    _staggerCtrl.dispose();
    super.dispose();
  }

  void _handleDismiss() {
    Navigator.pop(context);
    widget.onDismiss?.call();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          // ── Confetti ──────────────────────────────────────────────
          SizedBox(
            width: 380,
            height: 420,
            child: CustomPaint(painter: _ParticlePainter(_particles)),
          ),

          // ── Card ──────────────────────────────────────────────────
          Container(
            margin: const EdgeInsets.only(top: 50),
            width: 380,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF1A1A2E),
                  Color(0xFF16213E),
                  Color(0xFF0F3460),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFB14EFF).withOpacity(0.4),
                  blurRadius: 40,
                  spreadRadius: 2,
                ),
                BoxShadow(
                  color: const Color(0xFF00E5FF).withOpacity(0.2),
                  blurRadius: 60,
                  spreadRadius: -5,
                  offset: const Offset(0, 20),
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1.5,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Stack(
                children: [
                  // Shimmer overlay
                  AnimatedBuilder(
                    animation: _shimmer,
                    builder: (_, __) => Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(_shimmer.value - 1, -1),
                            end: Alignment(_shimmer.value + 0.5, 1),
                            colors: [
                              Colors.transparent,
                              Colors.white.withOpacity(0.04),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.fromLTRB(28, 48, 28, 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // ── Title ────────────────────────────────
                        FadeTransition(
                          opacity: _titleFade,
                          child: SlideTransition(
                            position: _titleSlide,
                            child: Column(
                              children: [
                                ShaderMask(
                                  shaderCallback: (bounds) =>
                                      const LinearGradient(
                                        colors: [
                                          Color(0xFFFFD700),
                                          Color(0xFFFF6B9D),
                                          Color(0xFFB14EFF),
                                        ],
                                      ).createShader(bounds),
                                  child: Text(
                                    widget.title,
                                    style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  height: 2,
                                  width: 60,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(2),
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFFD700),
                                        Color(0xFFB14EFF),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ── Message ──────────────────────────────
                        FadeTransition(
                          opacity: _bodyFade,
                          child: SlideTransition(
                            position: _bodySlide,
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                color: Colors.white.withOpacity(0.06),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.08),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: LinearGradient(
                                        colors: [
                                          const Color(
                                            0xFF00FF87,
                                          ).withOpacity(0.2),
                                          const Color(
                                            0xFF00E5FF,
                                          ).withOpacity(0.2),
                                        ],
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.check_circle_rounded,
                                      color: Color(0xFF00FF87),
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Text(
                                      widget.message,
                                      style: const TextStyle(
                                        color: Color(0xFFB0BEC5),
                                        fontSize: 14,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // ── Stats Row ────────────────────────────
                        if (widget.stats.isNotEmpty) ...[
                          const SizedBox(height: 16),
                          FadeTransition(
                            opacity: _bodyFade,
                            child: Row(
                              children: widget.stats
                                  .map(
                                    (s) => Expanded(
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                          right: s != widget.stats.last
                                              ? 10
                                              : 0,
                                        ),
                                        child: _StatChip(
                                          icon: s.icon,
                                          label: s.label,
                                          color: s.color,
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ],

                        const SizedBox(height: 24),

                        // ── Button ───────────────────────────────
                        FadeTransition(
                          opacity: _btnFade,
                          child: _GlowButton(
                            label: widget.buttonLabel,
                            onTap: _handleDismiss,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Floating Emoji ────────────────────────────────────────
          Positioned(
            top: 0,
            child: AnimatedBuilder(
              animation: Listenable.merge([_emojiScale, _pulse]),
              builder: (_, __) => Transform.scale(
                scale: _emojiScale.value * _pulse.value,
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2D1B69), Color(0xFF11998E)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB14EFF).withOpacity(0.6),
                        blurRadius: 24,
                        spreadRadius: 2,
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.2),
                      width: 2,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      widget.emoji,
                      style: const TextStyle(fontSize: 40),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Stat Chip ───────────────────────────────────────────────────────────────
class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: color.withOpacity(0.1),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Glow Button ─────────────────────────────────────────────────────────────
class _GlowButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _GlowButton({required this.label, required this.onTap});

  @override
  State<_GlowButton> createState() => _GlowButtonState();
}

class _GlowButtonState extends State<_GlowButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
    );
    _scale = Tween<double>(begin: 1, end: 0.95).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        setState(() => _pressed = true);
        _ctrl.forward();
      },
      onTapUp: (_) {
        setState(() => _pressed = false);
        _ctrl.reverse();
        widget.onTap();
      },
      onTapCancel: () {
        setState(() => _pressed = false);
        _ctrl.reverse();
      },
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) =>
            Transform.scale(scale: _scale.value, child: child),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: double.infinity,
          height: 52,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Color(0xFFB14EFF), Color(0xFF00E5FF)],
            ),
            boxShadow: _pressed
                ? []
                : [
                    BoxShadow(
                      color: const Color(0xFFB14EFF).withOpacity(0.5),
                      blurRadius: 20,
                      offset: const Offset(0, 6),
                    ),
                  ],
          ),
          child: Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

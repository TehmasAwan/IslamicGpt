import 'package:flutter/material.dart';

class AppColors {
  // ─── Brand Colors ────────────────────────────────────────────────
  static const Color primary = Color(0xFF1B4332); // Deep Forest Green
  static const Color primaryLight = Color(0xFF2D6A4F);
  static const Color accent = Color(0xFFD4AF37); // Gold
  static const Color accentLight = Color(0xFFFACC15);
  static const Color purple = Color(0xFF7C3AED); // Vivid Purple
  static const Color purpleDeep = Color(0xFF4C1D95);
  static const Color purpleLight = Color(0xFFA78BFA);
  static const Color teal = Color(0xFF0D9488);
  static const Color rose = Color(0xFFE11D48);

  // ─── Backgrounds (Light) ─────────────────────────────────────────
  static const Color background = Color(0xFFF5F3FF); // Soft lavender-white
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFF3F0FF);

  // ─── Backgrounds (Dark) ──────────────────────────────────────────
  static const Color darkBackground = Color(0xFF0F0A1E); // Deep space purple
  static const Color darkSurface = Color(0xFF1A1033);
  static const Color darkSurfaceVariant = Color(0xFF231844);
  static const Color darkCard = Color(0xFF1E1535);

  // ─── Text ────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF4A4A6A);
  static const Color textMuted = Color(0xFF9090B0);
  static const Color darkTextPrimary = Color(0xFFEEEEFF);
  static const Color darkTextSecondary = Color(0xFFBBBBDD);
  static const Color darkTextMuted = Color(0xFF7777AA);

  // ─── States ──────────────────────────────────────────────────────
  static const Color error = Color(0xFFDC2626);
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFF59E0B);

  // ─── Gradients ───────────────────────────────────────────────────

  // Hero / splash gradient (dark green → purple)
  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF1B4332), Color(0xFF4C1D95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Purple gradient (buttons, send button, etc.)
  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFF4C1D95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gold/Accent gradient
  static const LinearGradient goldGradient = LinearGradient(
    colors: [Color(0xFFD4AF37), Color(0xFFFACC15)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Teal gradient (events, learn, etc.)
  static const LinearGradient tealGradient = LinearGradient(
    colors: [Color(0xFF0D9488), Color(0xFF0E7490)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Rose gradient
  static const LinearGradient roseGradient = LinearGradient(
    colors: [Color(0xFFE11D48), Color(0xFF9F1239)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Green gradient (primary screens)
  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Primary gradient (general)
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF1B4332), Color(0xFF2D6A4F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Card purple gradient (softer)
  static const LinearGradient cardPurpleGradient = LinearGradient(
    colors: [Color(0xFFEDE9FE), Color(0xFFF5F3FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Dark hero gradient
  static const LinearGradient darkHeroGradient = LinearGradient(
    colors: [Color(0xFF1A0A3C), Color(0xFF0F1A3E)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Sunset gradient (for interesting cards)
  static const LinearGradient sunsetGradient = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFFE11D48)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Ocean gradient (for mosques/prayer)
  static const LinearGradient oceanGradient = LinearGradient(
    colors: [Color(0xFF0D9488), Color(0xFF0E7490)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ─── Glassmorphism ───────────────────────────────────────────────
  static Color glassLight = Colors.white.withOpacity(0.15);
  static Color glassDark = Colors.white.withOpacity(0.05);
}

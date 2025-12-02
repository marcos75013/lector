import 'package:flutter/material.dart';

/// Retourne l'emoji drapeau à partir du code pays (ex: "FR" → 🇫🇷)
String flagEmoji(String countryCode) {
  if (countryCode.length != 2) return "🌐";
  final int first = countryCode.codeUnitAt(0) - 0x41 + 0x1F1E6;
  final int second = countryCode.codeUnitAt(1) - 0x41 + 0x1F1E6;
  return String.fromCharCode(first) + String.fromCharCode(second);
}

/// Convertit un code langue comme "fr-FR" en tuple (langue, pays)
Map<String, String> parseLocale(String locale) {
  final parts = locale.split('-');
  return {
    'lang': parts.isNotEmpty ? parts.first.toUpperCase() : '??',
    'country': parts.length > 1 ? parts.last.toUpperCase() : '??',
  };
}

class LanguageDropdown extends StatelessWidget {
  final List<String> languages;
  final String selectedLanguage;
  final ValueChanged<String> onChanged;

  const LanguageDropdown({
    super.key,
    required this.languages,
    required this.selectedLanguage,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: languages.contains(selectedLanguage)
          ? selectedLanguage
          : (languages.isNotEmpty ? languages.first : null),
      items: languages.map((lang) {
        final parsed = parseLocale(lang);
        final flag = flagEmoji(parsed['country'] ?? '??');
        final code = parsed['country'] ?? '??';

        return DropdownMenuItem<String>(
          value: lang,
          child: Row(
            children: [
              Text(flag, style: const TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Text(
                code,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) onChanged(value);
      },
      decoration: InputDecoration(
        labelText: "Langue de lecture",
        labelStyle: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        filled: true,
        fillColor: Colors.white,
      ),
      dropdownColor: Colors.white,
    );
  }
}

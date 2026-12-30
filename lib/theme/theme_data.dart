import 'package:material_ui/material_ui.dart';

const kPrimary = Color(0xFF34736C);
const kAccent = Color(0xFF4FA39A);
const kMint = Color(0xFFD3FBF1);
const kBackground = Color(0xFFF8F7F4);
const kText = Color(0xFF111827);
const kGrey = Color(0xFF6B7280);
const kBorder = Color(0xFFD9DEE3);
const kBadge = Color(0xFFC93A32);

const kTitleStyle = TextStyle(
  fontSize: 28,
  fontWeight: FontWeight.w700,
  color: kText,
);

const kHeaderStyle = TextStyle(
  fontSize: 24,
  fontWeight: FontWeight.w700,
  color: Colors.white,
);

const kSubtitleStyle = TextStyle(fontSize: 16, color: kGrey, height: 1.5);

const kSectionStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w700,
  color: kText,
);

const kGreenStyle = TextStyle(
  fontSize: 14,
  fontWeight: FontWeight.w700,
  color: kPrimary,
);

const kButtonStyle = TextStyle(
  fontFamily: 'OpenSans',
  fontSize: 17,
  fontWeight: FontWeight.w700,
);

const kShadow = [
  BoxShadow(color: Color(0x14111827), blurRadius: 12, offset: Offset(0, 4)),
];

final kCardDecoration = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(14),
  border: Border.all(color: kBorder),
);

final _buttonShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(16),
);
const _buttonSize = Size.fromHeight(56);

OutlineInputBorder _border(Color color) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(14),
  borderSide: BorderSide(color: color),
);

final appTheme = ThemeData(
  fontFamily: 'OpenSans',
  colorScheme: ColorScheme.fromSeed(
    seedColor: kPrimary,
    primary: kPrimary,
    secondary: kAccent,
    surface: kBackground,
    onSurface: kText,
    error: kBadge,
  ),
  scaffoldBackgroundColor: kBackground,
  dividerTheme: const DividerThemeData(color: kBorder),
  badgeTheme: const BadgeThemeData(
    backgroundColor: kBadge,
    textColor: Colors.white,
  ),
  snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    shape: Border(bottom: BorderSide(color: kBorder)),
    foregroundColor: kText,
    scrolledUnderElevation: 0,
    titleTextStyle: TextStyle(
      fontFamily: 'OpenSans',
      fontSize: 20,
      fontWeight: FontWeight.w700,
      color: kText,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.all(18),
    hintStyle: const TextStyle(color: kGrey),
    prefixIconColor: kGrey,
    suffixIconColor: kGrey,
    enabledBorder: _border(kBorder),
    focusedBorder: _border(kPrimary),
    errorBorder: _border(kBadge),
    focusedErrorBorder: _border(kBadge),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: kPrimary,
      foregroundColor: Colors.white,
      elevation: 3,
      shadowColor: kPrimary,
      minimumSize: _buttonSize,
      shape: _buttonShape,
      textStyle: kButtonStyle,
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: kBadge,
      side: const BorderSide(color: kBadge),
      minimumSize: _buttonSize,
      shape: _buttonShape,
      textStyle: kButtonStyle,
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: kPrimary,
      textStyle: kButtonStyle.copyWith(fontSize: 15),
    ),
  ),
);

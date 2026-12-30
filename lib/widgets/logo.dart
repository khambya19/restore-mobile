import 'package:material_ui/material_ui.dart';

import '../theme/theme_data.dart';

class Logo extends StatelessWidget {
  const Logo({super.key, required this.size, this.white = false});

  final double size;
  final bool white;

  @override
  Widget build(BuildContext context) {
    final main = white ? Colors.white : kPrimary;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: main,
            borderRadius: BorderRadius.circular(size / 4),
            boxShadow: kShadow,
          ),
          child: Text(
            'R',
            style: TextStyle(
              color: white ? kPrimary : Colors.white,
              fontSize: size * .55,
              height: 1,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        SizedBox(width: size / 5),
        Text(
          'ReStore',
          style: TextStyle(
            color: main,
            fontSize: size * .58,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

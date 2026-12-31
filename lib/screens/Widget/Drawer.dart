import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../theming/Ligth.dart';
import '../../theming/bloc/cubit.dart';

class AppDrawer extends StatelessWidget {
  AppDrawer({super.key, required this.OnDrawerCliked});
  final Function OnDrawerCliked;

  @override
  Widget build(BuildContext context) {
    final bloc = context.watch<ThemeCubit>();
    final viewport = MediaQuery.sizeOf(context).width;
    final narrow = viewport < 340;
    final width = (viewport * (narrow ? .88 : .74)).clamp(0.0, 320.0).toDouble();
    final textStyle = GoogleFonts.poppins(
      color: Colors.white,
      fontSize: narrow ? 13 : 16,
      fontWeight: FontWeight.bold,
    );

    Widget drawerRow(String asset, String label, {Widget? trailing}) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: narrow ? 10 : 14, vertical: 12),
        child: Row(
          children: [
            Image.asset(asset, width: 22, height: 22, fit: BoxFit.contain),
            const SizedBox(width: 8),
            Expanded(child: Text(label, style: textStyle)),
            if (trailing != null) trailing,
          ],
        ),
      );
    }

    return SizedBox(
      width: width,
      child: Material(
        color: Colors.black,
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              Container(
                width: double.infinity,
                height: narrow ? 100 : 135,
                color: Colors.white,
                child: Center(
                  child: Text('News', style: GoogleFonts.poppins(
                    color: Colors.black, fontSize: narrow ? 24 : 30,
                  )),
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () {
                  Navigator.pop(context);
                  OnDrawerCliked();
                },
                child: drawerRow('assets/icons/Home.png', 'Go To Home'),
              ),
              const Divider(color: Colors.white, indent: 12, endIndent: 12),
              drawerRow(
                'assets/icons/roller-paint-brush.png',
                'Theming',
                trailing: SizedBox(
                  width: narrow ? 48 : 58,
                  height: 40,
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: Switch(
                      value: bloc.baseColor is LigthMode,
                      onChanged: (_) => bloc.chnageTheme(),
                    ),
                  ),
                ),
              ),
              const Divider(color: Colors.white, indent: 12, endIndent: 12),
              drawerRow('assets/icons/globe-alt.png', 'Language'),
            ],
          ),
        ),
      ),
    );
  }
}

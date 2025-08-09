import 'package:flutter/material.dart';
import 'package:odev3/components/my_container.dart';
import 'package:odev3/l10n/app_localizations.dart';
import 'package:odev3/theme/app_colors.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  @override
  Widget build(BuildContext context) {
    var _screen = MediaQuery.of(context);
    final double _screenWidth = _screen.size.width;
    var appL = AppLocalizations.of(context);
    return Scaffold(
      body: Container(
        color: AppColors.mainColor,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: _screenWidth * 0.28,
                height: _screenWidth * 0.28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/avatar.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 25),
              Text(
                "Dartan FLUTMAN",
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  fontFamily: "Pacifico",
                ),
              ),
              SizedBox(height: 8),

              Text(
                appL!.unvan,
                style: TextStyle(
                  color: AppColors.textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 20),

              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: MyContainer(
                      txt: "+1 (555) 123-4567",
                      vIcon: Icon(
                        Icons.phone,
                        color: AppColors.textColor,
                        size: 24,
                      ),
                      vWidth: _screenWidth * 0.8,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: MyContainer(
                      txt: "dartanflutman@gmail.com",
                      vIcon: Icon(
                        Icons.mail,
                        color: AppColors.textColor,
                        size: 24,
                      ),
                      vWidth: _screenWidth * 0.8,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

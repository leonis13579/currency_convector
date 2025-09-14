import 'package:currency_convector/presentation/features/conversion/store/conversion_cubit.dart';
import 'package:currency_convector/presentation/features/rates/store/rates_cubit.dart';
import 'package:currency_convector/presentation/features/settings/store/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:currency_convector/presentation/features/rates/pages/rates_page.dart';
import 'package:currency_convector/presentation/features/conversion/pages/conversion_page.dart';
import 'package:currency_convector/presentation/features/settings/pages/settings_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 1;

  final List<Widget> _pages = [
    const RatesPage(),
    const ConversionPage(),
    const SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => SettingsCubit()..initialize()),
          BlocProvider(create: (context) => RatesCubit()..initialize()),
          BlocProvider(create: (context) => ConversionCubit()..initialize()),
        ],
        child: IndexedStack(
          index: _currentIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.trending_up),
            label: 'Курсы валют',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'Конвертация',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Настройки',
          ),
        ],
      ),
    );
  }
}

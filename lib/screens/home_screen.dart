import 'package:flutter/material.dart';
import 'categories/categories_screen.dart';
import '/screens/account/account_screen.dart';
import '/screens/courses/courses_list_screen.dart';

import '/helper/constants.dart';
import 'courses/courses_favorite.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static String id = 'home page';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String currentUser = '';
  String appBarTitle = 'الصفحة الرئيسية';
  int selectedIndex = 2;

  PageController pageController = PageController(initialPage: 2);
  @override
  void initState() {
    super.initState();
  }

  void getScreenTitle() {
    if (selectedIndex == 0) {
      appBarTitle = 'الفئات';
    }
    if (selectedIndex == 1) {
      appBarTitle = 'كورساتي';
    }
    if (selectedIndex == 3) {
      appBarTitle = 'المفضلة';
    }
    if (selectedIndex == 2) {
      appBarTitle = 'الصفحة الرئيسية';
    }
    if (selectedIndex == 4) {
      appBarTitle = 'الحساب';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        drawer: Drawer(
          width: 200,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(
                duration: Duration(microseconds: 500),
                curve: Curves.fastOutSlowIn,
                decoration: BoxDecoration(
                  color: kPrimaryColor,
                  image: DecorationImage(
                    image: AssetImage('assets/images/logo.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 15),
                      child: Text(
                        'TechCourse',
                        style: TextStyle(color: kSecondaryColor),
                      ),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: Icon(Icons.account_circle),
                title: Text('الحساب'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                shape: RoundedRectangleBorder(
                  side: BorderSide(color: Colors.blueGrey, width: 0.5),
                ),
                leading: Icon(Icons.settings),
                title: Text('الإعدادات'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),

        appBar: AppBar(
          actions: [
            Row(
              children: [
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.notifications, color: Colors.white),
                ),
              ],
            ),
          ],
          leading: Builder(
            builder: (context) => IconButton(
              icon: Icon(Icons.menu, color: kTextColor),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
          ),
          backgroundColor: kPrimaryColor,
          title: Text(
            appBarTitle,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: kTextColor,
            ),
          ),
          centerTitle: true,
        ),
        body: SafeArea(
          minimum: EdgeInsets.all(8),
          child: PageView(
            controller: pageController,
            onPageChanged: (value) {
              setState(() {
                selectedIndex = value;
                getScreenTitle();
              });
            },
            children: [
              CategoryScreen(isHomeScreen: true),
              Center(child: Text('كورساتي')),
              CoursesListScreen(),
              CoursesFavorite(),
              AccountScreen(),
            ],
          ),
        ),
        bottomNavigationBar: CustomNavigationBar(
          selectedIndex: selectedIndex,
          pageController: pageController,
        ),
      ),
    );
  }
}

//---------------------------------------------------------

class CustomNavigationBar extends StatefulWidget {
  const CustomNavigationBar({
    super.key,
    required this.pageController,
    required this.selectedIndex,
  });
  final PageController pageController;
  final int selectedIndex;
  @override
  State<CustomNavigationBar> createState() => _CustomNavigationBarState();
}

class _CustomNavigationBarState extends State<CustomNavigationBar> {
  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: widget.selectedIndex,
      onDestinationSelected: (value) {
        widget.pageController.jumpToPage(value);
      },
      indicatorColor: Colors.blueGrey,
      animationDuration: Duration(seconds: 1),
      labelTextStyle: WidgetStatePropertyAll(
        TextStyle(color: kTextColor, fontWeight: FontWeight.bold),
      ),
      backgroundColor: kPrimaryColor,
      destinations: [
        NavigationDestination(
          tooltip: 'الفئات',
          icon: Icon(Icons.menu_open_outlined, color: kTextColor),
          selectedIcon: Icon(Icons.menu_open, color: kTextColor),
          label: 'الفئات',
        ),
        NavigationDestination(
          icon: Icon(Icons.play_arrow, color: kTextColor),
          label: 'كورساتي',
          tooltip: 'كورساتي',
        ),
        NavigationDestination(
          tooltip: 'الرئيسية',
          selectedIcon: Icon(Icons.home, color: kTextColor),
          icon: Icon(Icons.home_outlined, color: kTextColor),
          label: 'الرئيسية',
        ),

        NavigationDestination(
          icon: Icon(Icons.favorite_outline, color: kTextColor),
          label: 'المفضلة',
          tooltip: 'المفضلة',
        ),

        NavigationDestination(
          tooltip: 'الحساب',
          icon: Icon(Icons.person_outline, color: kTextColor),
          selectedIcon: Icon(Icons.person, color: kTextColor),
          label: 'الحساب',
        ),
      ],
    );
  }
}

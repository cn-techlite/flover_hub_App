// ignore_for_file: library_private_types_in_public_api, use_build_context_synchronously, deprecated_member_use

import 'dart:async';
import 'dart:ui';
import 'package:flover_hub/core/components/utils/size_config.dart';
import 'package:flover_hub/core/components/widgets/app_text.dart';

import '../components/utils/colors.dart';
import '../components/utils/package_export.dart';

final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

class HomeScreenPage extends StatefulWidget {
  const HomeScreenPage({super.key});

  @override
  _NavBarfeaturestate createState() => _NavBarfeaturestate();
}

class _NavBarfeaturestate extends State<HomeScreenPage>
    with WidgetsBindingObserver {
  Duration remaining = const Duration(
    days: 3,
    hours: 24,
    minutes: 0,
    seconds: 0,
  );
  Timer? timer;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // Add observer
    setStatus(true);
    startCountdown();
  }

  void startCountdown() {
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (remaining.inSeconds > 0) {
        setState(() {
          remaining = Duration(seconds: remaining.inSeconds - 1);
        });
      } else {
        timer?.cancel();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Remove observer
    super.dispose();
    timer?.cancel();
  }

  void setStatus(bool status) async {}

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint("Lifecycle state: $state");
    switch (state) {
      case AppLifecycleState.resumed:
        setStatus(true);
        break;
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        setStatus(false);
        break;
    }
  }

  int tabselected = 0;

  Future<bool> _onPopInvoked(bool isPop, pop) async {
    // Otherwise show exit dialog
    return (await showDialog(
          context: context,
          barrierDismissible: true,
          useRootNavigator: false,
          builder: (context) => BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
            child: AlertDialog(
              title: const Text(
                'Exit App',
                style: TextStyle(color: AppColors.primary),
              ),
              content: const Text(
                'Do you want to exit the app?',
                style: TextStyle(color: AppColors.primary),
              ),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              actions: <Widget>[
                TextButton(
                  child: const Text(
                    'Yes',
                    style: TextStyle(color: Colors.black),
                  ),
                  onPressed: () {
                    SystemNavigator.pop();
                  },
                ),
                TextButton(
                  child: const Text(
                    'No',
                    style: TextStyle(color: AppColors.primary),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop(false);
                  },
                ),
              ],
            ),
          ),
        )) ??
        false;
  }

  String twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final days = twoDigits(remaining.inDays);
    final hours = twoDigits(remaining.inHours % 24);
    final mins = twoDigits(remaining.inMinutes % 60);
    final secs = twoDigits(remaining.inSeconds % 60);
    return PopScope(
      onPopInvokedWithResult: _onPopInvoked,
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.white,

        body: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [
                Color(0xFF5A0CC2), // Bright purple top
                Color(0xFF3E0A66), // Deep purple middle
                Color(0xFF1D0033), // Very dark purple bottom
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  //mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(Icons.arrow_back, color: AppColors.white),
                    ),
                    Expanded(
                      child: const AppText(
                        isBody: true,
                        text: "Enter to win the Oraimo OpenSnap",
                        textAlign: TextAlign.center,
                        fontSize: 18,
                        color: AppColors.white,
                        fontStyle: FontStyle.normal,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
                addVerticalSpacing(15),
                Center(
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none, // allow overflow
                    children: [
                      /// Bottom image (the big box)
                      Image.asset(
                        'assets/images/box_icon.png',
                        width: 45.widthAdjusted,
                        height: 30.heightAdjusted,
                        fit: BoxFit.contain,
                      ),

                      /// Top image (the earbuds / oraimo icon)
                      Positioned(
                        top: -30.heightAdjusted,

                        child: Image.asset(
                          'assets/images/oraimo_icon.png',
                          width: 45
                              .widthAdjusted, // smaller so it stays inside the box
                          height: 45.heightAdjusted,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        addVerticalSpacing(2),
                        const AppText(
                          isBody: false,
                          text: "DRAWS END IN",
                          textAlign: TextAlign.center,
                          fontSize: 18,
                          color: AppColors.bodyGrey,
                          fontStyle: FontStyle.normal,
                          fontWeight: FontWeight.w800,
                        ),
                        addVerticalSpacing(2),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _timeBox(days, "Days"),
                            _timeBox(hours, "Hours"),
                            _timeBox(mins, "Mins"),
                            _timeBox(secs, "Secs"),
                          ],
                        ),
                        addVerticalSpacing(2),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.10),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const AppText(
                            isBody: false,
                            text: "4,327 USERS HAVE ENTERED SO FAR",
                            textAlign: TextAlign.center,
                            fontSize: 12,
                            color: AppColors.bodyWhite,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w400,
                          ),
                        ),

                        Image.asset(
                          'assets/images/announcement_icon.png',
                          width: 15.widthAdjusted,
                          height: 13.heightAdjusted,
                          fit: BoxFit.contain,
                        ),
                        Center(
                          child: const AppText(
                            isBody: false,
                            text: "QUALIFICATION RULE",
                            textAlign: TextAlign.center,
                            fontSize: 22,
                            color: AppColors.bodyWhite,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        addVerticalSpacing(1),
                        Center(
                          child: const AppText(
                            isBody: false,
                            text:
                                "Invite at least 2 friends who sign up through your link to qualify.",
                            textAlign: TextAlign.center,
                            fontSize: 12,
                            color: AppColors.bodyWhite,
                            fontStyle: FontStyle.normal,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        addVerticalSpacing(3),
                        inviteSection(context),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // TIME BOX WIDGET
  Widget _timeBox(String value, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.10),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget inviteSection(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 3.heightAdjusted,
        horizontal: 3.widthAdjusted,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF5D2B95), // purple card background
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ========== Invite Button ==========
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 1.8.heightAdjusted),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.group_add, color: Colors.black87, size: 16),
                SizedBox(width: 2.widthAdjusted),
                Text(
                  "Invite Friends Now",
                  style: TextStyle(
                    fontSize: 15.textSize,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 3.heightAdjusted),

          // ========== Profile Avatar ==========
          CircleAvatar(
            radius: 18.widthAdjusted,
            backgroundColor: Colors.white.withOpacity(0.2),
            child: CircleAvatar(
              radius: 15.widthAdjusted,
              backgroundImage: AssetImage("assets/images/profile_image.png"),
            ),
          ),

          SizedBox(height: 2.heightAdjusted),

          // ========== Secondary Text ==========
          Text(
            "Once your second friend joins, you're\nautomatically entered.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 12.textSize,
              fontWeight: FontWeight.w400,
            ),
          ),

          SizedBox(height: 2.heightAdjusted),

          // ========== Divider ==========
          Container(
            width: double.infinity,
            height: 1,
            color: Colors.white.withOpacity(0.12),
          ),

          SizedBox(height: 3.heightAdjusted),

          // ========== Title Text ==========
          Text(
            "Invite your friends quick & easy.",
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.textSize,
              fontWeight: FontWeight.w600,
            ),
          ),

          SizedBox(height: 2.heightAdjusted),

          // ========== Referral Link Box ==========
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 3.widthAdjusted,
              vertical: 1.8.heightAdjusted,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF7C4DCC),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "https://bravoo.ref/12419",
                  style: TextStyle(color: Colors.white, fontSize: 13.textSize),
                ),
                Icon(Icons.copy, color: Colors.white, size: 18),
              ],
            ),
          ),

          SizedBox(height: 3.heightAdjusted),

          // ========== Social Buttons ==========
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              socialIcon("assets/images/whatsapp.png", "Whatsapp"),
              socialIcon("assets/images/twitter.png", "X (Twitter)"),
              socialIcon("assets/images/linkedin.png", "LinkedIn"),
            ],
          ),

          SizedBox(height: 3.heightAdjusted),

          // ========== Footer ==========
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "You referred",
                style: TextStyle(color: Colors.white, fontSize: 13.textSize),
              ),
              Row(
                children: [
                  Icon(Icons.person, size: 16, color: Colors.white),
                  SizedBox(width: 1.widthAdjusted),
                  Text(
                    "1",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 13.textSize,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Social icon helper
  Widget socialIcon(String img, String label) {
    return Column(
      children: [
        Container(
          width: 17.widthAdjusted,
          height: 17.widthAdjusted,
          padding: EdgeInsets.all(3.widthAdjusted),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Image.asset(img, fit: BoxFit.contain),
        ),
        SizedBox(height: 1.heightAdjusted),
        Text(
          label,
          style: TextStyle(
            color: Colors.white.withOpacity(0.9),
            fontSize: 12.textSize,
          ),
        ),
      ],
    );
  }
}

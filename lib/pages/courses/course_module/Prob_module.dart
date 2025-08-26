import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class ProbPage extends StatefulWidget {
  final String targetKey;
  const ProbPage({required this.targetKey, Key? key}) : super(key: key);

  @override
  _ProbPageState createState() => _ProbPageState();
}

class _ProbPageState extends State<ProbPage> {
  final List<String> videoURLs = [
    'https://www.youtube.com/watch?v=6sq2o1atWLY&t=1s',
    'https://www.youtube.com/watch?v=3TOcNkdJGrM',
    'https://www.youtube.com/watch?v=gWvoznlJ2-I',
    'https://www.youtube.com/watch?v=WN9Mks1s4tM&t=1s',
    'https://www.youtube.com/watch?v=X0AZ6CriKpg',
    'https://www.youtube.com/watch?v=X0AZ6CriKpg',
    'https://www.youtube.com/watch?v=qNATvBDifpk',
  ];
  final ScrollController _scrollController = ScrollController();
  final Map<String, GlobalKey> _keys = {
    'Module1': GlobalKey(),
    'Module2': GlobalKey(),
    'Module3': GlobalKey(),
    'Module4': GlobalKey(),
    'Module5': GlobalKey(),
    'Module6': GlobalKey(),
    'Module7': GlobalKey(),
    'Module8': GlobalKey(),
  };

  late List<YoutubePlayerController> _controllers;
  final TextEditingController _urlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeControllers();

    // Ensure scrolling to target key after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToKey();
    });
  }

  void _initializeControllers() {
    _controllers = videoURLs.map((url) {
      final videoId = YoutubePlayer.convertUrlToId(url) ?? '';
      return YoutubePlayerController(
        initialVideoId: videoId,
        flags: const YoutubePlayerFlags(
          autoPlay: false,
          mute: false,
          enableCaption: false,
        ),
      );
    }).toList();
  }

  void _scrollToKey() {
    final keyContext = _keys[widget.targetKey]?.currentContext;
    if (keyContext != null) {
      Future.delayed(const Duration(milliseconds: 300), () {
        Scrollable.ensureVisible(
          keyContext,
          duration: const Duration(milliseconds: 500),
          alignment: 0.1,
        );
      });
    } else {
      debugPrint("Target key '${widget.targetKey}' not found!");
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 60,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_new),
          color: Colors.black,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text("Personal Finance"),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )),
        backgroundColor: Colors.yellow,
      ),
      backgroundColor: const Color.fromARGB(255, 19, 19, 19),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              _buildHeading('Module1', "Module 1"),
              const Text(
                'WHAT IS PERSONAL FINANCE?',
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Personal finance refers to how you manage your money, including earning, saving, spending, and investing. '
                  'It’s an essential life skill that helps you make informed decisions about your financial future. Good personal finance habits allow you to meet short-term needs, '
                  'achieve long-term goals, and prepare for unexpected situations. Whether it’s setting up a budget, opening a savings account, or learning to spend wisely, '
                  'personal finance helps you build a stable and secure life.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'WHY PERSONAL FINANCE MATTERS?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  '1.Teaches responsibility and independence.'
                  '\n'
                  '2.Builds habits for managing money effectively.'
                  '\n'
                  '3.Helps avoid debt and financial stress.'
                  '\n'
                  '4.Ensures preparedness for emergencies or big expenses.'
                  '\n'
                  '5.Encourages saving and investment for future goals.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[0]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[0]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module2', "Module 2"),
              const Text(
                '1. EARNING MONEY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Spending money wisely means prioritizing needs over wants and thinking critically before making purchases. Tracking expenses helps you see where your money goes and identify areas to cut back. Smart spending ensures you live within your means while saving for the future.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. BUDGETING BASICS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'A budget is a plan that divides your income into categories like savings, needs, and wants. It ensures you don’t overspend and helps you achieve financial goals. A common budgeting method is the 50/30/20 rule:'
                  '\n'
                  'Rule1: 50% for needs (essentials like food, rent, and bills).'
                  '\n'
                  'Rule2: 30% for wants (extras like entertainment or hobbies).'
                  '\n'
                  'Rule3: 20% for savings or paying off debt.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3. SPENDING WISELY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Spending money wisely means prioritizing needs over wants and thinking critically before making purchases. Tracking expenses helps you see where your money goes and identify areas to cut back. Smart spending ensures you live within your means while saving for the future.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '4. SAVING MONEY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Saving is setting aside a portion of your income to use later. It’s a critical habit for financial security and achieving goals. Savings can be short-term (for smaller goals like toys or gifts) or long-term (for bigger investments like college or emergencies). Using tools like piggy banks or savings accounts helps organize and grow savings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '5. INVESTING',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Investing is putting money into something that can grow in value over time, like stocks, mutual funds, or real estate. Though more relevant for adults, kids can learn the concept by “investing” time or effort into projects that yield rewards later.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '6. MANAGING DEBT',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Involves borrowing money that you need to pay back with interest. Understanding debt teaches the importance of borrowing responsibly and avoiding financial burdens.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[1]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[1]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module3', "Module 3"),
              const Text(
                '1. SAVING ACCOUNTS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Banks offer savings accounts to keep money safe and help it grow with interest. Interest is the reward banks give for storing money, encouraging long-term savings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. BUDGETING TOOLS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'There are many ways to track a budget:'
                  '\n'
                  'way1: Using notebooks for recording expenses.'
                  '\n'
                  'way2: Mobile apps that automate budgeting.'
                  '\n'
                  'way3: Envelope systems where you divide cash into categories.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3. SAVING MONEY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Saving is setting aside a portion of your income to use later. It’s a critical habit for financial security and achieving goals. Savings can be short-term (for smaller goals like toys or gifts) or long-term (for bigger investments like college or emergencies). Using tools like piggy banks or savings accounts helps organize and grow savings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '4. DIGITAL BANKING',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Online banking makes managing money easier with tools like mobile apps, online transfers, and digital payments.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[2]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[2]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module4', "Module 4"),
              const Text(
                '1. NEEDS VS WANTS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Understanding the difference between needs and wants is a cornerstone of financial literacy:'
                  '\n'
                  '1: Needs: Essentials like food, shelter, clothing, and education.'
                  '\n'
                  '2: Wants: Non-essentials like gadgets, games, or luxury items. Prioritizing needs ensures financial security, while controlling wants helps save money for future goals.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. EMERGENCY FUNDS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Short-Term and Long-Term Goals:'
                  '\n'
                  '1.Short-Term Goals: Saving for things like a toy, game, or small trip.'
                  '\n'
                  '2.Long-Term Goals: Saving for big milestones like college, a car, or starting a business. Setting clear goals helps stay motivated and focused.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3. THE POWER OF COMPOUND INTEREST',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Compound interest allows money to grow faster over time. For example, money in a savings account earns interest, and that interest earns more interest. Starting early means greater growth.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[3]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[3]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module5', "Module 5"),
              const Text(
                '1. TRACKING EXPENSES',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Keeping a record of every dollar spent helps you understand spending habits and find ways to save.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. SAVING CONSISTENTLY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Even small savings add up over time. Developing the habit of saving a portion of every income prepares you for bigger financial opportunities and challenges.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3. SETTING LIMITS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Decide in advance how much to spend on wants and entertainment to avoid overspending.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '4. LEARNING FROM MISTAKES',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Making financial mistakes is part of the learning process. The key is understanding what went wrong and improving your habits for the future.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '5. INVOLVING FAMILY',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Parents and guardians play a vital role in teaching personal finance. Discussing family budgets, shopping together, and opening savings accounts for kids are practical ways to learn.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[4]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[4]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module6', "Module 6"),
              const Text(
                '1. ALLOWENCE MANAGEMENT',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'For kids, managing allowances is a great way to learn budgeting, saving, and spending responsibly.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. SMALL BUISINESS VENTURE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Encourage kids to try simple businesses like selling crafts, running a lemonade stand, or mowing lawns. It teaches earning, profit, and reinvestment.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3. SHOPPING MART',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Learning to compare prices, look for discounts, and avoid impulse buying are important skills.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '4. UNDERSTANDING BILLS AND PAYMENT',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Kids can observe how adults pay bills and understand the importance of paying on time to avoid extra charges.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[5]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[5]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
              _buildHeading('Module7', "Module 7"),
              const Text(
                '1. IMPULSE SPENDING',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Buying things without thinking about their value can quickly drain savings. Setting spending limits helps control impulses.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '2. LACK OF AWARENESS',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Not knowing how much you’re spending or saving can lead to poor financial decisions. Regular reviews of your budget keep you on track.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                '3.PEER PRESSURE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  'Wanting to keep up with friends can lead to unnecessary spending. Staying focused on your goals helps resist this temptation.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[6]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[6]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 50),
              _buildHeading('Module8', "Module 8"),
              const Text(
                'ADVANTAGES:',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.all(15.0),
                child: Text(
                  '1. Confidence and Independence: Knowing how to handle money builds self-reliance.'
                  '\n'
                  '2. Financial Security: Good habits create a stable foundation for future success.'
                  '\n'
                  '3. Preparedness: Being financially literate ensures you’re ready for both opportunities and challenges.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
              SizedBox(
                height: 20,
              ),
              const Text(
                'Reference Video :',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // _buildVideoPlayer(_controllers[6]),
              ElevatedButton(
                onPressed: () {
                  launchUrl(Uri.parse(videoURLs[6]));
                },
                child: Text(
                  "Open in app",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeading(String key, String text) {
    return Container(
      key: _keys[key],
      padding: const EdgeInsets.all(16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildVideoPlayer(YoutubePlayerController controller) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        height: 160,
        width: 280,
        decoration: BoxDecoration(
          border: Border.all(color: Colors.yellow),
        ),
        child: YoutubePlayer(
          controller: controller,
          showVideoProgressIndicator: true,
          onReady: () {
            debugPrint('Player is ready.');
          },
        ),
      ),
    );
  }
}

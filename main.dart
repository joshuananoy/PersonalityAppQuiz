import 'package:flutter/material.dart';

void main() {
  runApp(const PersonalityQuizApp());
}

class PersonalityQuizApp extends StatelessWidget {
  const PersonalityQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
          brightness: Brightness.light, primarySwatch: Colors.indigo),
      darkTheme:
      ThemeData(brightness: Brightness.dark, primarySwatch: Colors.indigo),
      home: const SplashScreen(),
    );
  }
}

/* ---------------- GLOBAL STORAGE ---------------- */
// Store full quiz details including selected answers
class QuizResult {
  final List<String> questions;
  final List<String> selectedAnswers;
  final String result;

  QuizResult({
    required this.questions,
    required this.selectedAnswers,
    required this.result,
  });
}

QuizResult? lastQuizResult;

/* ---------------- SPLASH SCREEN ---------------- */

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.psychology, size: 120, color: Colors.indigo),
            SizedBox(height: 20),
            Text(
              'Personality Test',
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 15),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}

/* ---------------- HOME PAGE ---------------- */

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userNickname = "User";

  final TextEditingController _nicknameController = TextEditingController();

  @override
  void dispose() {
    _nicknameController.dispose();
    super.dispose();
  }

  void _editNickname() {
    _nicknameController.text = userNickname;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Edit Nickname"),
          content: TextField(
            controller: _nicknameController,
            decoration: const InputDecoration(
              hintText: "Enter your nickname",
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  userNickname = _nicknameController.text.trim().isEmpty
                      ? userNickname
                      : _nicknameController.text.trim();
                });
                Navigator.pop(context);
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        centerTitle: true,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              accountName: Text(userNickname),
              accountEmail: const Text("personality@app.com"),
              currentAccountPicture: const CircleAvatar(
                child: Icon(Icons.person, size: 40),
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: Theme.of(context).brightness == Brightness.dark
                      ? [Colors.black, Colors.grey.shade900]
                      : [Colors.indigo.shade400, Colors.indigo.shade700],
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text("Edit Nickname"),
              onTap: _editNickname,
            ),
            ListTile(
              leading: const Icon(Icons.history),
              title: const Text("View Previous Result"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PreviousResultPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text("About App"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutPage()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Logout pressed")),
                );
              },
            ),
          ],
        ),
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [Colors.black, Colors.grey.shade900]
                : [Colors.indigo.shade200, Colors.indigo.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.psychology,
                  size: 110,
                  color: Colors.white,
                ),
                const SizedBox(height: 20),
                const Text(
                  'Personality Test',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 40),
                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24)),
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        buildHomeButton(
                          context,
                          icon: Icons.play_arrow_rounded,
                          label: 'Start Quiz',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const QuizPage()),
                            );
                          },
                        ),
                        buildHomeButton(
                          context,
                          icon: Icons.history,
                          label: 'View Previous Result',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const PreviousResultPage()),
                            );
                          },
                        ),
                        buildHomeButton(
                          context,
                          icon: Icons.info_outline,
                          label: 'About App',
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const AboutPage()),
                            );
                          },
                        ),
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

  Widget buildHomeButton(BuildContext context,
      {required IconData icon,
        required String label,
        required VoidCallback onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton.icon(
        icon: Icon(icon, size: 26),
        label: Text(
          label,
          style: const TextStyle(fontSize: 18),
        ),
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(double.infinity, 55),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
        onPressed: onTap,
      ),
    );
  }
}

/* ---------------- QUIZ PAGE ---------------- */

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> with SingleTickerProviderStateMixin {
  int currentQuestion = 0;
  List<String> selectedAnswers = [];
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  Map<String, int> scores = {
    'Leader': 0,
    'Thinker': 0,
    'Creative': 0,
    'Supporter': 0,
  };

  final List<Map<String, dynamic>> questions = [
    {
      'question': 'What do you usually do in group work?',
      'answers': {
        'Take charge and organize': 'Leader',
        'Plan and analyze': 'Thinker',
        'Share creative ideas': 'Creative',
        'Help everyone cooperate': 'Supporter',
      }
    },
    {
      'question': 'How do you solve problems?',
      'answers': {
        'Act confidently': 'Leader',
        'Think logically': 'Thinker',
        'Find unique solutions': 'Creative',
        'Support others': 'Supporter',
      }
    },
    {
      'question': 'Your friends describe you as:',
      'answers': {
        'Confident': 'Leader',
        'Smart': 'Thinker',
        'Imaginative': 'Creative',
        'Caring': 'Supporter',
      }
    },
    {
      'question': 'Your ideal job involves:',
      'answers': {
        'Managing people': 'Leader',
        'Solving problems': 'Thinker',
        'Designing things': 'Creative',
        'Helping others': 'Supporter',
      }
    },
    {
      'question': 'When stressed, you:',
      'answers': {
        'Stay strong': 'Leader',
        'Think calmly': 'Thinker',
        'Express creatively': 'Creative',
        'Seek support': 'Supporter',
      }
    },
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(_controller);
    _controller.forward();
  }

  void nextQuestion(String personality) {
    _controller.reverse().then((_) {
      setState(() {
        scores[personality] = scores[personality]! + 1;
        selectedAnswers.add(personality);
        currentQuestion++;
      });
      _controller.forward();
    });
  }

  void goBack() {
    if (currentQuestion > 0) {
      _controller.reverse().then((_) {
        setState(() {
          currentQuestion--;
          String last = selectedAnswers.removeLast();
          scores[last] = scores[last]! - 1;
        });
        _controller.forward();
      });
    }
  }

  String getResult() {
    return scores.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;
  }

  String getInterpretation(String type) {
    switch (type) {
      case 'Leader':
        return 'You are confident and enjoy leading others.';
      case 'Thinker':
        return 'You are logical and enjoy problem solving.';
      case 'Creative':
        return 'You are imaginative and expressive.';
      case 'Supporter':
        return 'You are caring and value harmony.';
      default:
        return '';
    }
  }

  IconData getIcon(String type) {
    switch (type) {
      case 'Leader':
        return Icons.star;
      case 'Thinker':
        return Icons.psychology;
      case 'Creative':
        return Icons.brush;
      case 'Supporter':
        return Icons.favorite;
      default:
        return Icons.person;
    }
  }

  Color getButtonColor(String type, bool isSelected) {
    if (isSelected) return Colors.amber.shade700; // Highlighted
    if (Theme.of(context).brightness == Brightness.dark) {
      return Colors.grey.shade800; // Dark mode
    } else {
      return Colors.indigo; // Light mode
    }
  }

  Color getButtonTextColor(String type, bool isSelected) {
    if (isSelected) return Colors.black;
    return Colors.white;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool finished = currentQuestion >= questions.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz'), centerTitle: true),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [Colors.black, Colors.grey.shade900]
                : [Colors.indigo.shade200, Colors.indigo.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: finished
              ? buildResult()
              : FadeTransition(opacity: _fadeAnimation, child: buildQuestion()),
        ),
      ),
    );
  }

  Widget buildQuestion() {
    Map<String, String> answers =
    questions[currentQuestion]['answers'] as Map<String, String>;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Question ${currentQuestion + 1}/${questions.length}',
              style: const TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            Text(
              '${((currentQuestion + 1) / questions.length * 100).toInt()}%',
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: (currentQuestion + 1) / questions.length,
          color: Colors.white,
          backgroundColor: Colors.white30,
        ),
        const SizedBox(height: 20),
        Card(
          elevation: 8,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text(
              questions[currentQuestion]['question'] as String,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 20),
        ...answers.entries.map((entry) {
          bool isSelected = selectedAnswers.length > currentQuestion &&
              selectedAnswers[currentQuestion] == entry.value;
          return Container(
            margin: const EdgeInsets.symmetric(vertical: 6),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                backgroundColor: getButtonColor(entry.value, isSelected),
                elevation: isSelected ? 10 : 5,
              ),
              onPressed: () => nextQuestion(entry.value),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(entry.key,
                      style: TextStyle(
                          fontSize: 18,
                          color: getButtonTextColor(entry.value, isSelected))),
                  Icon(getIcon(entry.value), color: Colors.white),
                ],
              ),
            ),
          );
        }).toList(),
        const SizedBox(height: 10),
        if (currentQuestion > 0)
          TextButton.icon(
            onPressed: goBack,
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            label: const Text(
              'Back',
              style: TextStyle(color: Colors.white),
            ),
          ),
      ],
    );
  }

  Widget buildResult() {
    String finalResult = getResult();

    // Store the full quiz result
    lastQuizResult = QuizResult(
      questions: questions.map((q) => q['question'] as String).toList(),
      selectedAnswers: selectedAnswers.toList(),
      result: finalResult,
    );

    return Center(
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        elevation: 12,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(getIcon(finalResult), size: 80, color: Colors.indigo),
              const SizedBox(height: 20),
              Text(
                finalResult,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Text(
                getInterpretation(finalResult),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18, height: 1.4),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18)),
                ),
                child: const Text('Back to Home', style: TextStyle(fontSize: 18)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

/* ---------------- PREVIOUS RESULT PAGE ---------------- */

class PreviousResultPage extends StatelessWidget {
  const PreviousResultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Previous Result'),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [Colors.black, Colors.grey.shade900]
                : [Colors.indigo.shade200, Colors.indigo.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: lastQuizResult == null
                ? const Center(
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Text(
                  'No quiz taken yet.',
                  style: TextStyle(
                      fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
            )
                : Card(
              margin: const EdgeInsets.symmetric(
                  horizontal: 24, vertical: 40),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24)),
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(
                      child: Column(
                        children: [
                          Icon(Icons.history, size: 80, color: Colors.indigo),
                          const SizedBox(height: 20),
                          Text(
                            'Final Result: ${lastQuizResult!.result}',
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 30),
                        ],
                      ),
                    ),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: lastQuizResult!.questions.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding:
                          const EdgeInsets.symmetric(vertical: 8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Q${index + 1}: ${lastQuizResult!.questions[index]}',
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Your Answer: ${lastQuizResult!.selectedAnswers[index]}',
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    Center(
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18)),
                        ),
                        child: const Text(
                          'Back to Home',
                          style: TextStyle(fontSize: 18),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


/* ---------------- ABOUT PAGE ---------------- */

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About App'),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [Colors.black, Colors.grey.shade900]
                : [Colors.indigo.shade200, Colors.indigo.shade600],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Card(
              elevation: 10,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24)),
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: const [
                    Icon(
                      Icons.info_outline,
                      size: 80,
                      color: Colors.indigo,
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Personality Test App',
                      textAlign: TextAlign.center,
                      style:
                      TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 15),
                    Text(
                      'This application helps users identify their personality type '
                          'based on simple questions.\n\n'
                          'You can take a quiz, view previous results, and learn more about your personality.\n\n'
                          'Built using Flutter.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, height: 1.4),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}


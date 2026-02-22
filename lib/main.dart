import 'package:flutter/material.dart';

void main() {
  runApp(const MyPortfolio());
}

class MyPortfolio extends StatefulWidget {
  const MyPortfolio({super.key});

  @override
  State<MyPortfolio> createState() => _MyPortfolioState();
}

class _MyPortfolioState extends State<MyPortfolio> {
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
      ),
      home: PortfolioPage(
        toggleTheme: () {
          setState(() {
            isDark = !isDark;
          });
        },
      ),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  final VoidCallback toggleTheme;

  PortfolioPage({super.key, required this.toggleTheme});

  final ScrollController _scrollController = ScrollController();

  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  void scrollToSection(GlobalKey key) {
    Scrollable.ensureVisible(
      key.currentContext!,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ibrahim Portfolio"),
        actions: [
          if (!isMobile)
            TextButton(
              onPressed: () => scrollToSection(aboutKey),
              child: const Text("About"),
            ),
          if (!isMobile)
            TextButton(
              onPressed: () => scrollToSection(skillsKey),
              child: const Text("Skills"),
            ),
          if (!isMobile)
            TextButton(
              onPressed: () => scrollToSection(projectsKey),
              child: const Text("Projects"),
            ),
          if (!isMobile)
            TextButton(
              onPressed: () => scrollToSection(contactKey),
              child: const Text("Contact"),
            ),
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: toggleTheme,
          )
        ],
      ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            sectionContainer(
              key: aboutKey,
              child: const AboutSection(),
            ),
            sectionContainer(
              key: skillsKey,
              child: const SkillsSection(),
            ),
            sectionContainer(
              key: projectsKey,
              child: const ProjectsSection(),
            ),
            sectionContainer(
              key: contactKey,
              child: const ContactSection(),
            ),
          ],
        ),
      ),
    );
  }

  Widget sectionContainer({required GlobalKey key, required Widget child}) {
    return Container(
      key: key,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: child,
    );
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("About Me",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        Text(
          "Flutter Developer and Embedded Systems Engineer with FPGA & VHDL experience. "
          "Passionate about building scalable applications and smart systems.",
          style: TextStyle(fontSize: 18),
        ),
      ],
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Skills",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        Wrap(
          spacing: 15,
          runSpacing: 15,
          children: [
            SkillChip("Flutter"),
            SkillChip("Dart"),
            SkillChip("VHDL"),
            SkillChip("FPGA"),
            SkillChip("C++"),
            SkillChip("Git"),
          ],
        ),
      ],
    );
  }
}

class SkillChip extends StatelessWidget {
  final String skill;
  const SkillChip(this.skill, {super.key});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(skill),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Projects",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        ProjectCard(
          title: "Smart Home FPGA System",
          description: "VHDL-based smart controller implemented on FPGA.",
        ),
        SizedBox(height: 20),
        ProjectCard(
          title: "Flutter E-Commerce App",
          description:
              "Responsive full-stack e-commerce app built with Flutter.",
        ),
      ],
    );
  }
}

class ProjectCard extends StatelessWidget {
  final String title;
  final String description;

  const ProjectCard({
    required this.title,
    required this.description,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(description),
          ],
        ),
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text("Contact",
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        SizedBox(height: 20),
        Text("Email: ibrahim@example.com"),
        Text("GitHub: github.com/yourusername"),
        Text("LinkedIn: linkedin.com/in/yourprofile"),
      ],
    );
  }
}
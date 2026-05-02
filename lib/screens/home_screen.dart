import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/skill_provider.dart';
import '../models/skill.dart';
import 'details_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  void _showAddSkillModal(
    BuildContext context,
    bool isDark, {
    Skill? existingSkill,
  }) {
    final titleController = TextEditingController(
      text: existingSkill?.title ?? '',
    );
    final expertController = TextEditingController(
      text: existingSkill?.providerName ?? '',
    );
    final descController = TextEditingController(
      text: existingSkill?.description ?? '',
    );
    final categoryController = TextEditingController(
      text: existingSkill?.category ?? '',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        padding: EdgeInsets.only(
          top: 20,
          left: 20,
          right: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              existingSkill == null ? 'Add New Skill' : 'Update Skill',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white : Colors.teal[800],
              ),
            ),
            const SizedBox(height: 20),
            _buildField(titleController, 'Skill Title', Icons.title, isDark),
            const SizedBox(height: 10),
            _buildField(expertController, 'Expert Name', Icons.person, isDark),
            const SizedBox(height: 10),
            _buildField(
              descController,
              'Description',
              Icons.description,
              isDark,
            ),
            const SizedBox(height: 10),
            _buildField(categoryController, 'Category', Icons.category, isDark),
            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal[600],
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                onPressed: () {
                  if (titleController.text.isNotEmpty) {
                    final provider = Provider.of<SkillProvider>(
                      context,
                      listen: false,
                    );

                    if (existingSkill == null) {
                      provider.addSkill(
                        titleController.text,
                        expertController.text,
                        descController.text,
                        categoryController.text,
                      );
                    } else {
                      provider.updateSkill(
                        existingSkill.id,
                        titleController.text,
                        expertController.text,
                        descController.text,
                        categoryController.text,
                      );
                    }
                    Navigator.pop(ctx);
                  }
                },
                child: Text(
                  existingSkill == null ? 'Save Skill' : 'Update Changes',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildField(
    TextEditingController ctrl,
    String label,
    IconData icon,
    bool isDark,
  ) {
    return TextField(
      controller: ctrl,
      style: TextStyle(color: isDark ? Colors.white : Colors.black),
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.teal),
        filled: true,
        fillColor: isDark ? Colors.white10 : Colors.grey[100],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<SkillProvider>(context, listen: false).fetchSkills(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final skillProvider = Provider.of<SkillProvider>(context);
    final isDark = skillProvider.isDarkMode;
    final skills = skillProvider.skills;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? [Colors.grey.shade900, Colors.black, Colors.grey.shade800]
                : [Colors.teal.shade50, Colors.white, Colors.teal.shade100],
          ),
        ),
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Row
              Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.search,
                        color: isDark
                            ? Colors.tealAccent
                            : Colors.teal.shade900,
                      ),
                      onPressed: () => showSearch(
                        context: context,
                        delegate: SkillSearchDelegate(skills),
                      ),
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'SkillSwap',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: isDark
                                ? Colors.tealAccent
                                : Colors.teal.shade900,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.info_outline,
                        color: isDark ? Colors.white70 : Colors.teal,
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AboutScreen(),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isDark ? Icons.light_mode : Icons.dark_mode,
                        color: isDark ? Colors.yellow : Colors.teal.shade900,
                      ),
                      onPressed: () => skillProvider.toggleDarkMode(),
                    ),
                  ],
                ),
              ),
              // Greeting
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, Amira! 👋',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDark ? Colors.white : Colors.teal.shade800,
                      ),
                    ),
                    Text(
                      'Explore skills to swap & grow',
                      style: TextStyle(
                        fontSize: 16,
                        color: isDark ? Colors.white60 : Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              Expanded(
                child: skillProvider.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(color: Colors.teal),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        itemCount: skills.length,
                        itemBuilder: (ctx, i) {
                          final skill = skills[i];
                          return Dismissible(
                            key: Key(skill.id),
                            direction: DismissDirection.endToStart,
                            confirmDismiss: (direction) async {
                              return await showDialog(
                                context: context,
                                builder: (ctx) => AlertDialog(
                                  backgroundColor: isDark
                                      ? const Color(0xFF1E1E1E)
                                      : Colors.white,
                                  title: Text(
                                    'Confirm Delete',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white
                                          : Colors.teal[800],
                                    ),
                                  ),
                                  content: Text(
                                    'Are you sure you want to delete this skill?',
                                    style: TextStyle(
                                      color: isDark
                                          ? Colors.white70
                                          : Colors.black87,
                                    ),
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.of(ctx).pop(false),
                                      child: const Text(
                                        'Cancel',
                                        style: TextStyle(color: Colors.grey),
                                      ),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.redAccent,
                                      ),
                                      onPressed: () =>
                                          Navigator.of(ctx).pop(true),
                                      child: const Text(
                                        'Delete',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            onDismissed: (direction) {
                              skillProvider.deleteSkill(skill.id);
                            },
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 20),
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.redAccent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                                size: 30,
                              ),
                            ),
                            child: Card(
                              elevation: 4,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                              color: isDark ? Colors.grey[850] : Colors.white,
                              child: ListTile(
                                contentPadding: const EdgeInsets.all(15),

                                onLongPress: () => _showAddSkillModal(
                                  context,
                                  isDark,
                                  existingSkill: skill,
                                ),
                                leading: CircleAvatar(
                                  backgroundColor: isDark
                                      ? Colors.teal.shade900
                                      : Colors.teal.shade50,
                                  child: Icon(
                                    skill.title.contains('Design')
                                        ? Icons.brush
                                        : Icons.code,
                                    color: isDark
                                        ? Colors.tealAccent
                                        : Colors.teal,
                                  ),
                                ),
                                title: Text(
                                  skill.title,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? Colors.white
                                        : Colors.black87,
                                  ),
                                ),
                                subtitle: Text(
                                  'Expert: ${skill.providerName}',
                                  style: TextStyle(
                                    color: isDark
                                        ? Colors.white54
                                        : Colors.grey,
                                  ),
                                ),
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailsScreen(skill: skill),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddSkillModal(context, isDark),
        backgroundColor: Colors.teal[700],
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Skill', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class SkillSearchDelegate extends SearchDelegate {
  final List<Skill> skills;
  SkillSearchDelegate(this.skills);

  @override
  List<Widget>? buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget? buildLeading(BuildContext context) => IconButton(
    icon: const Icon(Icons.arrow_back),
    onPressed: () => close(context, null),
  );

  @override
  Widget buildResults(BuildContext context) => _buildList(
    skills
        .where((s) => s.title.toLowerCase().contains(query.toLowerCase()))
        .toList(),
  );

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(
    skills
        .where((s) => s.title.toLowerCase().contains(query.toLowerCase()))
        .toList(),
  );

  Widget _buildList(List<Skill> results) {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: results.length,
        itemBuilder: (context, i) {
          return ListTile(
            leading: const Icon(Icons.star, color: Colors.teal),
            title: Text(
              results[i].title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text('Expert: ${results[i].providerName}'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailsScreen(skill: results[i]),
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/skill.dart';

class SkillProvider with ChangeNotifier {
  List<Skill> _skills = [];
  bool _isDarkMode = false;

  bool _isLoading = false;

  List<Skill> get skills => [..._skills];
  bool get isDarkMode => _isDarkMode;

  bool get isLoading => _isLoading;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  Future<void> fetchSkills() async {
    _isLoading = true;
    notifyListeners();

    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('skills')
          .get();

      _skills = snapshot.docs.map((doc) {
        final data = doc.data();
        return Skill(
          id: doc.id,
          title: data['title'] ?? '',
          providerName: data['expertName'] ?? '',
          description: data['description'] ?? '',
          category: data['category'] ?? 'General',
        );
      }).toList();
    } catch (error) {
      print("Error fetching skills: $error");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addSkill(
    String title,
    String expert,
    String description,
    String category,
  ) async {
    try {
      final response = await FirebaseFirestore.instance
          .collection('skills')
          .add({
            'title': title,
            'expertName': expert,
            'description': description,
            'category': category,
          });

      _skills.add(
        Skill(
          id: response.id,
          title: title,
          providerName: expert,
          description: description,
          category: category,
        ),
      );
      notifyListeners();
    } catch (error) {
      print("Error adding skill: $error");
    }
  }

  Future<void> updateSkill(
    String id,
    String title,
    String expert,
    String description,
    String category,
  ) async {
    try {
      await FirebaseFirestore.instance.collection('skills').doc(id).update({
        'title': title,
        'expertName': expert,
        'description': description,
        'category': category,
      });

      final index = _skills.indexWhere((skill) => skill.id == id);
      if (index >= 0) {
        _skills[index] = Skill(
          id: id,
          title: title,
          providerName: expert,
          description: description,
          category: category,
        );
        notifyListeners();
      }
    } catch (error) {
      print("Error updating skill: $error");
    }
  }

  Future<void> deleteSkill(String id) async {
    try {
      await FirebaseFirestore.instance.collection('skills').doc(id).delete();
      _skills.removeWhere((skill) => skill.id == id);
      notifyListeners();
    } catch (error) {
      print("Error deleting skill: $error");
    }
  }
}

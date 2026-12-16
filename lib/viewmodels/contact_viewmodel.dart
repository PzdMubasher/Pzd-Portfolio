import 'package:flutter/foundation.dart';
import '../data/models/profile_model.dart';
import '../data/repositories/portfolio_repository.dart';

/// ViewModel managing the Contact screen and interactive inquiry form.
class ContactViewModel extends ChangeNotifier {
  ContactViewModel(PortfolioRepository repository)
      : profile = repository.getProfile();

  final ProfileModel profile;

  String _name = '';
  String _email = '';
  String _subject = '';
  String _message = '';
  bool _isSubmitting = false;
  bool _submittedSuccessfully = false;

  String get name => _name;
  String get email => _email;
  String get subject => _subject;
  String get message => _message;
  bool get isSubmitting => _isSubmitting;
  bool get submittedSuccessfully => _submittedSuccessfully;

  void updateName(String value) {
    _name = value;
    _clearSuccessState();
  }

  void updateEmail(String value) {
    _email = value;
    _clearSuccessState();
  }

  void updateSubject(String value) {
    _subject = value;
    _clearSuccessState();
  }

  void updateMessage(String value) {
    _message = value;
    _clearSuccessState();
  }

  void _clearSuccessState() {
    if (_submittedSuccessfully) {
      _submittedSuccessfully = false;
      notifyListeners();
    }
  }

  String? validateName(String? value) {
    if (value == null || value.trim().length < 2) {
      return 'Please enter your name.';
    }
    return null;
  }

  String? validateEmail(String? value) {
    final trimmed = value?.trim() ?? '';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }

  String? validateMessage(String? value) {
    if (value == null || value.trim().length < 10) {
      return 'Please include a short message (at least 10 characters).';
    }
    return null;
  }

  String buildMailtoSubject() {
    final cleanSubject = _subject.trim();
    return cleanSubject.isEmpty
        ? 'Portfolio Inquiry from ${_name.trim()}'
        : cleanSubject;
  }

  String buildMailtoBody() {
    return 'Hi ${profile.name},\n\n${_message.trim()}\n\nBest regards,\n${_name.trim()}\n${_email.trim()}';
  }

  Future<void> markSubmitted() async {
    _isSubmitting = true;
    notifyListeners();
    await Future<void>.delayed(const Duration(milliseconds: 250));
    _isSubmitting = false;
    _submittedSuccessfully = true;
    notifyListeners();
  }

  void resetForm() {
    _name = '';
    _email = '';
    _subject = '';
    _message = '';
    _submittedSuccessfully = false;
    notifyListeners();
  }
}

// M4A2 Kilig: Profile Class. Replace each placeholder body.
// Read README.md for the rules. The tests call these classes directly.

import 'dart:io';

class Profile {
  final String name;
  int _age;
  String _bio = '';
  final List<String> _interests = [];

  Profile(this.name, int age) : _age = age {
    if (age < 18) {
      throw ArgumentError('Age must be 18 or older.');
    }
  }

  int get age => _age;

  set age(int value) {
    if (value < 18) {
      return;
    }
    _age = value;
  }

  String get bio => _bio;

  set bio(String value) {
    if (value.length > 150) {
      return;
    }
    _bio = value;
  }

  List<String> get interests => List.unmodifiable(_interests);

  bool addInterest(String interest) {
    final cleaned = interest.trim();
    if (cleaned.isEmpty) {
      return false;
    }

    final isDuplicate = _interests.any(
      (existing) => existing.toLowerCase() == cleaned.toLowerCase(),
      );
      if (isDuplicate) {
        return false;
      }

      if (_interests.length >= 5) {
        return false;
      }

      _interests.add(cleaned);
      return true;
  }

  String describe() {
    final bioText = _bio.isEmpty ? 'No bio yet' : _bio;
    return '$name, $age: $bioText';
  }
}

class VerifiedProfile extends Profile {
  VerifiedProfile(super.name, super.age);

  @override
  String describe() => '${super.describe()} (verified)';
}

// The console program. Read README.md for what it must ask and print.
// Run it with: dart run lib/profile.dart
void main() {
  final isInteractive = stdin.hasTerminal;

  if (isInteractive) stdout.write('Name: ');
  final name = (stdin.readLineSync() ?? '').trim();

  if (isInteractive) stdout.write('Age: ');
  final ageInput = (stdin.readLineSync() ?? '').trim();

  if (isInteractive) stdout.write('Bio: ');
  final bioInput = stdin.readLineSync() ?? '';

  if (isInteractive) stdout.write('Interests: ');
  final interestInput = stdin.readLineSync() ?? '';

  final parsedAge = int.tryParse(ageInput);
  if (parsedAge == null) {
    print('Age must be 18 or older.');
    return;
  }

  final Profile profile;
  try {
    profile = Profile(name, parsedAge);
  } on ArgumentError {
    print('Age must be 18 or older.');
    return;
  }

  profile.bio = bioInput;

  if (interestInput.trim().isNotEmpty) {
    for (final item in interestInput.split(',')) {
      final candidate = item.trim();
      final added = profile.addInterest(candidate);
      if (!added) {
        print('Could not add: $candidate');
      }
    }
  }
  print(profile.describe());
}

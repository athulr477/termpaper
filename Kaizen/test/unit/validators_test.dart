import 'package:flutter_test/flutter_test.dart';
import 'package:kaizen/core/utils/validators.dart';

void main() {
  group('Validators', () {
    group('email', () {
      test('returns error when email is null', () {
        expect(Validators.email(null), isNotNull);
      });

      test('returns error when email is empty', () {
        expect(Validators.email(''), isNotNull);
      });

      test('returns error when email is invalid', () {
        expect(Validators.email('invalid'), isNotNull);
        expect(Validators.email('test@'), isNotNull);
        expect(Validators.email('@test.com'), isNotNull);
      });

      test('returns null when email is valid', () {
        expect(Validators.email('test@example.com'), isNull);
        expect(Validators.email('user.name@domain.co'), isNull);
      });
    });

    group('password', () {
      test('returns error when password is null', () {
        expect(Validators.password(null), isNotNull);
      });

      test('returns error when password is empty', () {
        expect(Validators.password(''), isNotNull);
      });

      test('returns error when password is too short', () {
        expect(Validators.password('12345'), isNotNull);
      });

      test('returns null when password is valid', () {
        expect(Validators.password('123456'), isNull);
        expect(Validators.password('securePassword123'), isNull);
      });
    });

    group('confirmPassword', () {
      test('returns error when passwords do not match', () {
        final validator = Validators.confirmPassword('password123');
        expect(validator('different'), isNotNull);
      });

      test('returns error when confirm password is empty', () {
        final validator = Validators.confirmPassword('password123');
        expect(validator(''), isNotNull);
        expect(validator(null), isNotNull);
      });

      test('returns null when passwords match', () {
        final validator = Validators.confirmPassword('password123');
        expect(validator('password123'), isNull);
      });
    });

    group('name', () {
      test('returns error when name is null', () {
        expect(Validators.name(null), isNotNull);
      });

      test('returns error when name is empty', () {
        expect(Validators.name(''), isNotNull);
      });

      test('returns error when name is too short', () {
        expect(Validators.name('A'), isNotNull);
      });

      test('returns null when name is valid', () {
        expect(Validators.name('John'), isNull);
        expect(Validators.name('Ab'), isNull);
      });
    });

    group('surname', () {
      test('returns error when surname is null', () {
        expect(Validators.surname(null), isNotNull);
      });

      test('returns error when surname is too short', () {
        expect(Validators.surname('A'), isNotNull);
      });

      test('returns null when surname is valid', () {
        expect(Validators.surname('Doe'), isNull);
      });
    });

    group('required', () {
      test('returns error when value is null', () {
        expect(Validators.required(null), isNotNull);
      });

      test('returns error when value is empty', () {
        expect(Validators.required(''), isNotNull);
      });

      test('returns null when value is provided', () {
        expect(Validators.required('value'), isNull);
      });
    });

    group('projectTitle', () {
      test('returns error when title is too short', () {
        expect(Validators.projectTitle('AB'), isNotNull);
      });

      test('returns null when title is valid', () {
        expect(Validators.projectTitle('My Project'), isNull);
      });
    });

    group('taskTitle', () {
      test('returns error when title is empty', () {
        expect(Validators.taskTitle(''), isNotNull);
      });

      test('returns null when title is valid', () {
        expect(Validators.taskTitle('Task 1'), isNull);
      });
    });

    group('sprintTitle', () {
      test('returns error when title is empty', () {
        expect(Validators.sprintTitle(''), isNotNull);
      });

      test('returns null when title is valid', () {
        expect(Validators.sprintTitle('Sprint 1'), isNull);
      });
    });
  });
}

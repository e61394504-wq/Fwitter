// اختبارات تطبيق Pix
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_twitter_clone/helper/validator.dart';
import 'package:flutter_twitter_clone/helper/error_handler.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() {
  group('Validator Tests', () {
    final validator = Validator();
    
    test('should validate correct email', () {
      expect(validator.validateEmail('test@example.com'), isNull);
      expect(validator.validateEmail('user.name@domain.co.uk'), isNull);
      expect(validator.validateEmail('test123@gmail.com'), isNull);
    });
    
    test('should reject invalid email', () {
      expect(validator.validateEmail('invalid-email'), isNotNull);
      expect(validator.validateEmail('test@'), isNotNull);
      expect(validator.validateEmail('@domain.com'), isNotNull);
      expect(validator.validateEmail(''), isNotNull);
      expect(validator.validateEmail(null), isNotNull);
    });
    
    test('should validate strong password', () {
      expect(validator.validatePassword('StrongPass123!'), isNull);
      expect(validator.validatePassword('MySecure@Pass1'), isNull);
    });
    
    test('should reject weak password', () {
      expect(validator.validatePassword('123'), isNotNull);
      expect(validator.validatePassword('password'), isNotNull);
      expect(validator.validatePassword('PASSWORD'), isNotNull);
      expect(validator.validatePassword('Password'), isNotNull);
      expect(validator.validatePassword('Password123'), isNotNull);
      expect(validator.validatePassword(''), isNotNull);
      expect(validator.validatePassword(null), isNotNull);
    });
    
    test('should validate correct name', () {
      expect(validator.validateName('أحمد محمد'), isNull);
      expect(validator.validateName('Ahmed Mohamed'), isNull);
      expect(validator.validateName('سارة'), isNull);
    });
    
    test('should reject invalid name', () {
      expect(validator.validateName(''), isNotNull);
      expect(validator.validateName('A'), isNotNull);
      expect(validator.validateName('Ahmed123'), isNotNull);
      expect(validator.validateName(null), isNotNull);
    });
    
    test('should validate correct username', () {
      expect(validator.validateUsername('ahmed_mohamed'), isNull);
      expect(validator.validateUsername('user123'), isNull);
      expect(validator.validateUsername('my_username'), isNull);
    });
    
    test('should reject invalid username', () {
      expect(validator.validateUsername(''), isNotNull);
      expect(validator.validateUsername('ab'), isNotNull);
      expect(validator.validateUsername('123user'), isNotNull);
      expect(validator.validateUsername('admin'), isNotNull);
      expect(validator.validateUsername('user@name'), isNotNull);
      expect(validator.validateUsername(null), isNotNull);
    });
    
    test('should validate tweet content', () {
      expect(validator.validateTweet('هذا منشور تجريبي'), isNull);
      expect(validator.validateTweet('This is a test tweet'), isNull);
    });
    
    test('should reject invalid tweet', () {
      expect(validator.validateTweet(''), isNotNull);
      expect(validator.validateTweet(null), isNotNull);
      
      // منشور طويل جداً (أكثر من 280 حرف)
      String longTweet = 'هذا منشور طويل جداً ' * 20;
      expect(validator.validateTweet(longTweet), isNotNull);
    });
  });
  
  group('Password Strength Tests', () {
    test('should calculate password strength correctly', () {
      expect(Validator.getPasswordStrength('123'), equals(1)); // ضعيفة جداً
      expect(Validator.getPasswordStrength('password'), equals(1)); // ضعيفة جداً
      expect(Validator.getPasswordStrength('Password'), equals(2)); // ضعيفة
      expect(Validator.getPasswordStrength('Password123'), equals(3)); // متوسطة
      expect(Validator.getPasswordStrength('Password123!'), equals(4)); // قوية
    });
    
    test('should return correct strength text', () {
      expect(Validator.getPasswordStrengthText(1), equals('ضعيفة جداً'));
      expect(Validator.getPasswordStrengthText(2), equals('ضعيفة'));
      expect(Validator.getPasswordStrengthText(3), equals('متوسطة'));
      expect(Validator.getPasswordStrengthText(4), equals('قوية'));
      expect(Validator.getPasswordStrengthText(5), equals('قوية جداً'));
    });
  });
  
  group('Error Handler Tests', () {
    test('should handle Firebase Auth errors correctly', () {
      var error = FirebaseAuthException(code: 'user-not-found');
      expect(ErrorHandler.getFirebaseAuthErrorMessage(error), 
             equals('لا يوجد مستخدم بهذا البريد الإلكتروني'));
      
      error = FirebaseAuthException(code: 'wrong-password');
      expect(ErrorHandler.getFirebaseAuthErrorMessage(error), 
             equals('كلمة المرور غير صحيحة'));
      
      error = FirebaseAuthException(code: 'email-already-in-use');
      expect(ErrorHandler.getFirebaseAuthErrorMessage(error), 
             equals('البريد الإلكتروني مستخدم بالفعل'));
    });
    
    test('should identify retryable errors', () {
      expect(ErrorHandler.isRetryableError(SocketException('No internet')), isTrue);
      expect(ErrorHandler.isRetryableError(TimeoutException('Timeout', Duration(seconds: 30))), isTrue);
      expect(ErrorHandler.isRetryableError(ArgumentError('Invalid argument')), isFalse);
    });
  });
  
  group('Widget Tests', () {
    testWidgets('Error widget should display correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorHandler.buildErrorWidget('خطأ في التحميل'),
          ),
        ),
      );
      
      expect(find.text('خطأ في التحميل'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
    });
    
    testWidgets('No internet widget should display correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorHandler.buildNoInternetWidget(),
          ),
        ),
      );
      
      expect(find.text('لا يوجد اتصال بالإنترنت'), findsOneWidget);
      expect(find.byIcon(Icons.wifi_off), findsOneWidget);
    });
  });
}

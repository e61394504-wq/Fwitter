import 'dart:io';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ErrorHandler {
  /// معالجة أخطاء Firebase Auth
  static String getFirebaseAuthErrorMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'user-not-found':
        return 'لا يوجد مستخدم بهذا البريد الإلكتروني';
      case 'wrong-password':
        return 'كلمة المرور غير صحيحة';
      case 'email-already-in-use':
        return 'البريد الإلكتروني مستخدم بالفعل';
      case 'weak-password':
        return 'كلمة المرور ضعيفة جداً';
      case 'invalid-email':
        return 'البريد الإلكتروني غير صحيح';
      case 'user-disabled':
        return 'تم تعطيل هذا الحساب';
      case 'operation-not-allowed':
        return 'العملية غير مسموحة';
      case 'network-request-failed':
        return 'تحقق من اتصال الإنترنت';
      case 'too-many-requests':
        return 'محاولات كثيرة جداً، حاول لاحقاً';
      case 'invalid-credential':
        return 'بيانات الاعتماد غير صحيحة';
      case 'account-exists-with-different-credential':
        return 'يوجد حساب بنفس البريد الإلكتروني بطريقة تسجيل دخول مختلفة';
      case 'invalid-verification-code':
        return 'رمز التحقق غير صحيح';
      case 'invalid-verification-id':
        return 'معرف التحقق غير صحيح';
      case 'session-expired':
        return 'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مرة أخرى';
      case 'requires-recent-login':
        return 'يتطلب تسجيل دخول حديث لإجراء هذه العملية';
      default:
        return 'حدث خطأ في المصادقة: ${error.message ?? 'خطأ غير معروف'}';
    }
  }

  /// معالجة أخطاء Firestore
  static String getFirestoreErrorMessage(FirebaseException error) {
    switch (error.code) {
      case 'permission-denied':
        return 'ليس لديك صلاحية للوصول لهذه البيانات';
      case 'unavailable':
        return 'الخدمة غير متاحة حالياً، حاول لاحقاً';
      case 'deadline-exceeded':
        return 'انتهت مهلة الاتصال';
      case 'resource-exhausted':
        return 'تم تجاوز الحد المسموح للاستخدام';
      case 'failed-precondition':
        return 'فشل في تنفيذ العملية بسبب شرط مسبق';
      case 'aborted':
        return 'تم إلغاء العملية';
      case 'out-of-range':
        return 'القيمة خارج النطاق المسموح';
      case 'unimplemented':
        return 'العملية غير مدعومة';
      case 'internal':
        return 'خطأ داخلي في الخادم';
      case 'data-loss':
        return 'فقدان في البيانات';
      case 'unauthenticated':
        return 'يجب تسجيل الدخول أولاً';
      default:
        return 'حدث خطأ في قاعدة البيانات: ${error.message ?? 'خطأ غير معروف'}';
    }
  }

  /// معالجة أخطاء الشبكة
  static String getNetworkErrorMessage(dynamic error) {
    if (error is SocketException) {
      return 'لا يوجد اتصال بالإنترنت';
    }
    
    if (error is TimeoutException) {
      return 'انتهت مهلة الاتصال، حاول مرة أخرى';
    }
    
    if (error is HttpException) {
      return 'خطأ في الاتصال بالخادم';
    }
    
    return 'خطأ في الشبكة';
  }

  /// معالجة عامة للأخطاء
  static String getErrorMessage(dynamic error) {
    if (error is FirebaseAuthException) {
      return getFirebaseAuthErrorMessage(error);
    }
    
    if (error is FirebaseException) {
      return getFirestoreErrorMessage(error);
    }
    
    if (error is SocketException || error is TimeoutException || error is HttpException) {
      return getNetworkErrorMessage(error);
    }
    
    if (error is FormatException) {
      return 'تنسيق البيانات غير صحيح';
    }
    
    if (error is ArgumentError) {
      return 'قيمة غير صحيحة: ${error.message}';
    }
    
    if (error is StateError) {
      return 'حالة التطبيق غير صحيحة';
    }
    
    if (error is Exception) {
      return error.toString().replaceFirst('Exception: ', '');
    }
    
    return 'حدث خطأ غير متوقع';
  }

  /// عرض رسالة خطأ في dialog
  static void showErrorDialog(BuildContext context, String message, {String? title}) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(title ?? 'خطأ'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('موافق'),
          ),
        ],
      ),
    );
  }

  /// عرض رسالة خطأ في SnackBar
  static void showErrorSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 4),
        action: SnackBarAction(
          label: 'إغلاق',
          textColor: Colors.white,
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
          },
        ),
      ),
    );
  }

  /// عرض رسالة نجاح في SnackBar
  static void showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 3),
      ),
    );
  }

  /// عرض رسالة تحذير في SnackBar
  static void showWarningSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.orange,
        duration: Duration(seconds: 3),
      ),
    );
  }

  /// معالجة الأخطاء مع إعادة المحاولة
  static Future<T?> handleWithRetry<T>(
    Future<T> Function() operation, {
    int maxRetries = 3,
    Duration delay = const Duration(seconds: 1),
    bool Function(dynamic error)? shouldRetry,
  }) async {
    int attempts = 0;
    
    while (attempts < maxRetries) {
      try {
        return await operation();
      } catch (error) {
        attempts++;
        
        // فحص إذا كان يجب إعادة المحاولة
        if (shouldRetry != null && !shouldRetry(error)) {
          rethrow;
        }
        
        // إذا كانت هذه المحاولة الأخيرة، ارمي الخطأ
        if (attempts >= maxRetries) {
          rethrow;
        }
        
        // انتظار قبل إعادة المحاولة
        await Future.delayed(delay * attempts);
      }
    }
    
    return null;
  }

  /// فحص إذا كان الخطأ قابل لإعادة المحاولة
  static bool isRetryableError(dynamic error) {
    if (error is SocketException) return true;
    if (error is TimeoutException) return true;
    if (error is HttpException) return true;
    
    if (error is FirebaseException) {
      switch (error.code) {
        case 'unavailable':
        case 'deadline-exceeded':
        case 'internal':
          return true;
        default:
          return false;
      }
    }
    
    return false;
  }

  /// تسجيل الأخطاء للمراقبة
  static void logError(dynamic error, StackTrace? stackTrace, {
    String? context,
    Map<String, dynamic>? additionalData,
  }) {
    // يمكن إضافة خدمة مراقبة الأخطاء هنا مثل Crashlytics
    print('🔴 ERROR: $error');
    if (context != null) {
      print('📍 CONTEXT: $context');
    }
    if (additionalData != null) {
      print('📊 DATA: $additionalData');
    }
    if (stackTrace != null) {
      print('📚 STACK TRACE: $stackTrace');
    }
  }

  /// معالجة أخطاء التحميل
  static Widget buildErrorWidget(String message, {VoidCallback? onRetry}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Colors.red,
          ),
          SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: Text('إعادة المحاولة'),
            ),
          ],
        ],
      ),
    );
  }

  /// معالجة حالة عدم وجود اتصال بالإنترنت
  static Widget buildNoInternetWidget({VoidCallback? onRetry}) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off,
            size: 64,
            color: Colors.grey,
          ),
          SizedBox(height: 16),
          Text(
            'لا يوجد اتصال بالإنترنت',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 8),
          Text(
            'تحقق من اتصالك بالإنترنت وحاول مرة أخرى',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          ),
          if (onRetry != null) ...[
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: onRetry,
              child: Text('إعادة المحاولة'),
            ),
          ],
        ],
      ),
    );
  }
}
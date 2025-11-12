class Validator {
  bool _isNumeric(String s) {
    for (int i = 0; i < s.length; i++) {
      if (double.tryParse(s[i]) != null) {
        return true;
      }
    }
    return false;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    
    // تحسين regex للبريد الإلكتروني
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9.!#$%&'*+/=?^_`{|}~-]+@[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?(?:\.[a-zA-Z0-9](?:[a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)*$'
    );
    
    if (!emailRegex.hasMatch(value)) {
      return 'أدخل بريد إلكتروني صحيح';
    }
    
    // فحص طول البريد الإلكتروني
    if (value.length > 254) {
      return 'البريد الإلكتروني طويل جداً';
    }
    
    return null;
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'الاسم مطلوب';
    }
    
    if (value.length < 2) {
      return 'الاسم يجب أن يكون حرفين على الأقل';
    }
    
    if (value.length > 50) {
      return 'الاسم طويل جداً';
    }
    
    // فحص الأحرف المسموحة
    final nameRegex = RegExp(r'^[a-zA-Z\u0600-\u06FF\s]+$');
    if (!nameRegex.hasMatch(value)) {
      return 'الاسم يجب أن يحتوي على أحرف فقط';
    }
    
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'كلمة المرور مطلوبة';
    }
    
    if (value.length < 8) {
      return 'كلمة المرور يجب أن تكون 8 أحرف على الأقل';
    }
    
    if (value.length > 128) {
      return 'كلمة المرور طويلة جداً';
    }
    
    // فحص قوة كلمة المرور
    bool hasUppercase = value.contains(RegExp(r'[A-Z]'));
    bool hasLowercase = value.contains(RegExp(r'[a-z]'));
    bool hasDigits = value.contains(RegExp(r'[0-9]'));
    bool hasSpecialCharacters = value.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    
    if (!hasUppercase) {
      return 'كلمة المرور يجب أن تحتوي على حرف كبير';
    }
    
    if (!hasLowercase) {
      return 'كلمة المرور يجب أن تحتوي على حرف صغير';
    }
    
    if (!hasDigits) {
      return 'كلمة المرور يجب أن تحتوي على رقم';
    }
    
    if (!hasSpecialCharacters) {
      return 'كلمة المرور يجب أن تحتوي على رمز خاص';
    }
    
    // فحص الكلمات الشائعة
    List<String> commonPasswords = [
      'password', '123456', '123456789', 'qwerty', 'abc123',
      'password123', 'admin', 'letmein', 'welcome', 'monkey'
    ];
    
    if (commonPasswords.contains(value.toLowerCase())) {
      return 'كلمة المرور ضعيفة جداً، اختر كلمة مرور أقوى';
    }
    
    return null;
  }

  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'اسم المستخدم مطلوب';
    }
    
    if (value.length < 3) {
      return 'اسم المستخدم يجب أن يكون 3 أحرف على الأقل';
    }
    
    if (value.length > 20) {
      return 'اسم المستخدم طويل جداً';
    }
    
    final usernameRegex = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!usernameRegex.hasMatch(value)) {
      return 'اسم المستخدم يجب أن يحتوي على أحرف وأرقام و _ فقط';
    }
    
    // فحص أن لا يبدأ برقم
    if (RegExp(r'^[0-9]').hasMatch(value)) {
      return 'اسم المستخدم لا يجب أن يبدأ برقم';
    }
    
    // فحص الكلمات المحجوزة
    List<String> reservedWords = [
      'admin', 'root', 'user', 'test', 'api', 'www', 'mail',
      'support', 'help', 'info', 'contact', 'about', 'privacy'
    ];
    
    if (reservedWords.contains(value.toLowerCase())) {
      return 'اسم المستخدم محجوز، اختر اسماً آخر';
    }
    
    return null;
  }

  String? validateTweet(String? value) {
    if (value == null || value.isEmpty) {
      return 'المنشور لا يمكن أن يكون فارغاً';
    }
    
    if (value.length > 280) {
      return 'المنشور لا يمكن أن يتجاوز 280 حرف';
    }
    
    return null;
  }

  // فحص قوة كلمة المرور (0-5)
  static int getPasswordStrength(String password) {
    int strength = 0;
    
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[a-z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    
    return strength;
  }

  // الحصول على وصف قوة كلمة المرور
  static String getPasswordStrengthText(int strength) {
    switch (strength) {
      case 0:
      case 1:
        return 'ضعيفة جداً';
      case 2:
        return 'ضعيفة';
      case 3:
        return 'متوسطة';
      case 4:
        return 'قوية';
      case 5:
        return 'قوية جداً';
      default:
        return 'غير محدد';
    }
  }
}

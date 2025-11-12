/// إعدادات حساب الاختبار لتطبيق Pix
class TestAccount {
  // بيانات حساب الاختبار
  static const String email = 'pix@voxin.com';
  static const String password = 'PixTest2024!';
  static const String displayName = 'Pix Official';
  static const String userName = 'pix_official';
  static const String bio = 'الحساب الرسمي لتطبيق Pix - شبكة التواصل الاجتماعي الجديدة 🚀';
  static const String website = 'https://voxin.com';
  static const String location = 'الرياض، المملكة العربية السعودية';
  
  // معلومات إضافية
  static const bool isVerified = true;
  static const String profileImageUrl = 'https://via.placeholder.com/150/1DA1F2/FFFFFF?text=P';
  static const String bannerImageUrl = 'https://via.placeholder.com/600x200/1DA1F2/FFFFFF?text=Pix';
  
  // منشورات تجريبية
  static const List<String> sampleTweets = [
    'مرحباً بكم في Pix! 🎉 شبكة التواصل الاجتماعي الجديدة التي تركز على الخصوصية والأمان.',
    'ميزات Pix الجديدة:\n✅ تشفير شامل للرسائل\n✅ حماية متقدمة للخصوصية\n✅ واجهة مستخدم عصرية\n✅ دعم للغة العربية',
    'نحن نؤمن بأن التواصل الاجتماعي يجب أن يكون آمناً وخاصاً. لهذا أنشأنا Pix! 🔒',
    'شاركونا آراءكم حول التطبيق! نحن نستمع لكم دائماً 👂',
    'قريباً: ميزات جديدة مثيرة في Pix! ترقبوا التحديثات 🚀',
  ];
  
  // متابعين وهميين للاختبار
  static const List<Map<String, String>> sampleFollowers = [
    {
      'displayName': 'أحمد محمد',
      'userName': 'ahmed_mohamed',
      'bio': 'مطور تطبيقات موبايل',
    },
    {
      'displayName': 'فاطمة علي',
      'userName': 'fatima_ali',
      'bio': 'مصممة UI/UX',
    },
    {
      'displayName': 'محمد السعيد',
      'userName': 'mohamed_alsaeed',
      'bio': 'خبير أمن سيبراني',
    },
    {
      'displayName': 'نورا أحمد',
      'userName': 'nora_ahmed',
      'bio': 'كاتبة محتوى تقني',
    },
    {
      'displayName': 'عبدالله خالد',
      'userName': 'abdullah_khalid',
      'bio': 'مهندس برمجيات',
    },
  ];
  
  /// فحص إذا كان البريد الإلكتروني هو حساب الاختبار
  static bool isTestAccount(String email) {
    return email.toLowerCase() == TestAccount.email.toLowerCase();
  }
  
  /// الحصول على بيانات حساب الاختبار
  static Map<String, dynamic> getTestAccountData() {
    return {
      'email': email,
      'displayName': displayName,
      'userName': userName,
      'bio': bio,
      'website': website,
      'location': location,
      'isVerified': isVerified,
      'profileImageUrl': profileImageUrl,
      'bannerImageUrl': bannerImageUrl,
      'createdAt': DateTime.now().toUtc().toString(),
      'followersCount': sampleFollowers.length,
      'followingCount': 0,
      'tweetsCount': sampleTweets.length,
    };
  }
  
  /// إنشاء منشورات تجريبية
  static List<Map<String, dynamic>> getSampleTweets(String userId) {
    return sampleTweets.asMap().entries.map((entry) {
      int index = entry.key;
      String tweet = entry.value;
      
      return {
        'text': tweet,
        'userId': userId,
        'createdAt': DateTime.now().subtract(Duration(days: index)).toUtc().toString(),
        'likeCount': (index + 1) * 5,
        'retweetCount': (index + 1) * 2,
        'replyCount': index + 1,
        'isLiked': false,
        'isRetweeted': false,
      };
    }).toList();
  }
  
  /// إنشاء متابعين وهميين
  static List<Map<String, dynamic>> getSampleFollowers() {
    return sampleFollowers.asMap().entries.map((entry) {
      int index = entry.key;
      Map<String, String> follower = entry.value;
      
      return {
        'displayName': follower['displayName'],
        'userName': follower['userName'],
        'bio': follower['bio'],
        'profileImageUrl': 'https://via.placeholder.com/100/1DA1F2/FFFFFF?text=${follower['displayName']![0]}',
        'isVerified': index == 0, // المتابع الأول فقط موثق
        'followersCount': (index + 1) * 10,
        'followingCount': (index + 1) * 5,
        'tweetsCount': (index + 1) * 20,
        'createdAt': DateTime.now().subtract(Duration(days: (index + 1) * 30)).toUtc().toString(),
      };
    }).toList();
  }
  
  /// رسائل ترحيب للمستخدمين الجدد
  static const List<String> welcomeMessages = [
    'مرحباً بك في Pix! 🎉',
    'نحن سعداء لانضمامك إلى مجتمعنا',
    'لا تتردد في التواصل معنا إذا كان لديك أي استفسار',
    'استمتع بتجربة التواصل الآمن والخاص! 🔒',
  ];
  
  /// الحصول على رسالة ترحيب عشوائية
  static String getRandomWelcomeMessage() {
    final random = DateTime.now().millisecondsSinceEpoch % welcomeMessages.length;
    return welcomeMessages[random];
  }
  
  /// فحص صحة كلمة مرور حساب الاختبار
  static bool validateTestPassword(String inputPassword) {
    return inputPassword == password;
  }
  
  /// معلومات الاتصال
  static const Map<String, String> contactInfo = {
    'support_email': 'support@voxin.com',
    'website': 'https://voxin.com',
    'twitter': '@voxin_official',
    'linkedin': 'company/voxin',
    'github': 'voxin-dev',
  };
  
  /// الحصول على معلومات الاتصال
  static Map<String, String> getContactInfo() {
    return contactInfo;
  }
}
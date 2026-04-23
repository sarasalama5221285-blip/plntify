class PlantModel {
  final String id;
  final String name;
  final String nameAr;
  final String scientificName;
  final String category;
  final String categoryAr;
  final String imageUrl;
  final String description;
  final String difficulty;
  final String difficultyAr;
  final String light;
  final String water;
  final String temp;
  final String humidity;
  final bool isFavorite;
  final List<String> tags;

  const PlantModel({
    required this.id,
    required this.name,
    required this.nameAr,
    required this.scientificName,
    required this.category,
    required this.categoryAr,
    required this.imageUrl,
    required this.description,
    required this.difficulty,
    required this.difficultyAr,
    required this.light,
    required this.water,
    required this.temp,
    required this.humidity,
    this.isFavorite = false,
    this.tags = const [],
  });
}

class ReminderModel {
  final String id;
  final String plantName;
  final String plantNameAr;
  final String type;
  final String typeAr;
  final String time;
  final String repeat;
  final bool isActive;
  final String imageUrl;

  const ReminderModel({
    required this.id,
    required this.plantName,
    required this.plantNameAr,
    required this.type,
    required this.typeAr,
    required this.time,
    required this.repeat,
    this.isActive = true,
    required this.imageUrl,
  });
}

class DummyData {
  static const List<PlantModel> plants = [
    PlantModel(
      id: '1',
      name: 'Gentiana',
      nameAr: 'انايطنج',
      scientificName: 'Gentiana utriculosa',
      category: 'Flowering',
      categoryAr: 'ةرهزم تاتابن',
      imageUrl:
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      description:
          'تُعدّ الجنطيانا من أجمل النباتات الجبلية التي تتميز بأزهارها. رمز للنبل والجمال في المناطق الجبلية.',
      difficulty: 'Moderate',
      difficultyAr: 'متوسطة',
      light: '6-8 ساعات يومياً',
      water: 'منتظم عند جفاف السطح',
      temp: '°22 - °15',
      humidity: 'متوسطة',
      isFavorite: true,
      tags: ['جبلي', 'مزهر', 'معمر'],
    ),
    PlantModel(
      id: '2',
      name: 'Malacothamnus',
      nameAr: 'زهرة ملاكوثامنس',
      scientificName: 'Malacothamnus foliosus',
      category: 'Flowering',
      categoryAr: 'ةرهزم تاتابن',
      imageUrl:
          'https://images.unsplash.com/photo-1597848212624-a19eb35e2651?w=400',
      description: 'نبات جميل بأزهار وردية رائعة يزهر في الربيع.',
      difficulty: 'Easy',
      difficultyAr: 'سهلة',
      light: '6 ساعات يومياً',
      water: 'متوسط',
      temp: '°25 - °18',
      humidity: 'منخفضة',
      tags: ['وردي', 'ربيعي'],
    ),
    PlantModel(
      id: '3',
      name: 'Lotus',
      nameAr: 'لوتس أرجواني',
      scientificName: 'Lotus purpureus',
      category: 'Aquatic',
      categoryAr: 'يئام تابن',
      imageUrl:
          'https://images.unsplash.com/photo-1508193638397-1c4234db14d8?w=400',
      description: 'نبات مائي أرجواني اللون يزهر صيفاً.',
      difficulty: 'Hard',
      difficultyAr: 'صعبة',
      light: '8 ساعات يومياً',
      water: 'يومياً',
      temp: '°30 - °20',
      humidity: 'عالية جداً',
      tags: ['مائي', 'أرجواني'],
    ),
    PlantModel(
      id: '4',
      name: 'Echeveria',
      nameAr: 'إيكيفيريا الأنيقة',
      scientificName: 'Echeveria elegans',
      category: 'Succulent',
      categoryAr: 'تايراصع',
      imageUrl:
          'https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=400',
      description: 'نبات عصاري جميل سهل العناية مثالي للمنزل.',
      difficulty: 'Easy',
      difficultyAr: 'سهلة',
      light: '4-6 ساعات',
      water: 'نادر',
      temp: '°28 - °15',
      humidity: 'منخفضة',
      tags: ['عصاري', 'منزلي'],
    ),
    PlantModel(
      id: '5',
      name: 'Eriophyllum',
      nameAr: 'زهرة الشمس الصوف',
      scientificName: 'Eriophyllum lanosum',
      category: 'Flowering',
      categoryAr: 'ةرهزم تاتابن',
      imageUrl:
          'https://images.unsplash.com/photo-1490750967868-88df5691cc9c?w=400',
      description: 'نبات صغير جميل بأزهار صفراء مشمسة.',
      difficulty: 'Easy',
      difficultyAr: 'سهلة',
      light: '6 ساعات',
      water: 'متوسط',
      temp: '°26 - °16',
      humidity: 'متوسطة',
      tags: ['أصفر', 'صغير'],
    ),
    PlantModel(
      id: '6',
      name: 'Gentiana parryi',
      nameAr: 'جنطية باري',
      scientificName: 'Gentiana parryi',
      category: 'Flowering',
      categoryAr: 'ةرهزم تاتابن',
      imageUrl:
          'https://images.unsplash.com/photo-1416879595882-3373a0480b5b?w=400',
      description: 'نبات زينة جبلي بأزهار زرقاء نادرة الجمال.',
      difficulty: 'Hard',
      difficultyAr: 'صعبة',
      light: '5-7 ساعات',
      water: 'منتظم',
      temp: '°20 - °10',
      humidity: 'عالية',
      isFavorite: true,
      tags: ['أزرق', 'نادر', 'جبلي'],
    ),
  ];

  static const List<ReminderModel> reminders = [
    ReminderModel(
      id: '1',
      plantName: 'Gentiana',
      plantNameAr: 'انايطنج',
      type: 'Watering',
      typeAr: 'ري النبات',
      time: '08:00',
      repeat: 'يومياً',
      isActive: true,
      imageUrl:
          'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=200',
    ),
    ReminderModel(
      id: '2',
      plantName: 'Echeveria',
      plantNameAr: 'إيكيفيريا',
      type: 'Fertilizing',
      typeAr: 'تسميد النبات',
      time: '10:00',
      repeat: 'أسبوعياً',
      isActive: false,
      imageUrl:
          'https://images.unsplash.com/photo-1459411552884-841db9b3cc2a?w=200',
    ),
    ReminderModel(
      id: '3',
      plantName: 'Lotus',
      plantNameAr: 'لوتس',
      type: 'Repotting',
      typeAr: 'إعادة الزراعة',
      time: '16:00',
      repeat: 'شهرياً',
      isActive: true,
      imageUrl:
          'https://images.unsplash.com/photo-1508193638397-1c4234db14d8?w=200',
    ),
  ];

  static const List<Map<String, String>> categories = [
    {'ar': 'الكل', 'en': 'All', 'icon': '🌿'},
    {'ar': 'روهز', 'en': 'Flowers', 'icon': '🌸'},
    {'ar': 'رابص و تايراصع', 'en': 'Succulents', 'icon': '🌵'},
    {'ar': 'راجشأ', 'en': 'Trees', 'icon': '🌳'},
    {'ar': 'باشعأ', 'en': 'Herbs', 'icon': '🌱'},
    {'ar': 'هكاوف', 'en': 'Fruits', 'icon': '🍓'},
    {'ar': 'تاورضخ', 'en': 'Veggies', 'icon': '🥬'},
  ];

  static const List<Map<String, String>> chatMessages = [
    {
      'role': 'bot',
      'text': 'مرحباً! أنا مساعدك النباتي الذكي 🌿 كيف يمكنني مساعدتك اليوم؟',
    },
    {
      'role': 'user',
      'text': 'كيف أعتني بنبات الجنطيانا؟',
    },
    {
      'role': 'bot',
      'text':
          'الجنطيانا تحتاج إلى ضوء غير مباشر لمدة 6-8 ساعات يومياً، وريّ منتظم عند جفاف سطح التربة. تفضل درجات حرارة بين 15°-22° 🌡️',
    },
  ];
}

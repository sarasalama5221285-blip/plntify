// Shared mutable state using ValueNotifier (no extra packages needed)
import 'package:flutter/foundation.dart';

import 'data.dart';

class AppState {
  // My garden plants list
  static final myGardenPlants = ValueNotifier<List<PlantModel>>([
    DummyData.plants[0],
    DummyData.plants[3],
  ]);

  // My reminders list
  static final myReminders = ValueNotifier<List<ReminderModel>>(
    List.from(DummyData.reminders),
  );

  // My notes map plantId -> note text
  static final myNotes = ValueNotifier<Map<String, String>>({
    '1': 'تحتاج ري كل 3 أيام في الصيف، تأكد من تصريف الماء جيداً.',
  });

  static void addPlant(PlantModel plant) {
    final current = List<PlantModel>.from(myGardenPlants.value);
    if (!current.any((p) => p.id == plant.id)) {
      current.add(plant);
      myGardenPlants.value = current;
    }
  }

  static void removePlant(String id) {
    myGardenPlants.value =
        myGardenPlants.value.where((p) => p.id != id).toList();
  }

  static bool hasPlant(String id) =>
      myGardenPlants.value.any((p) => p.id == id);

  static void addReminder(ReminderModel r) {
    final current = List<ReminderModel>.from(myReminders.value);
    current.add(r);
    myReminders.value = current;
  }

  static void toggleReminder(String id) {
    myReminders.value = myReminders.value.map((r) {
      if (r.id == id) {
        return ReminderModel(
          id: r.id, plantName: r.plantName, plantNameAr: r.plantNameAr,
          type: r.type, typeAr: r.typeAr, time: r.time, repeat: r.repeat,
          isActive: !r.isActive, imageUrl: r.imageUrl,
        );
      }
      return r;
    }).toList();
  }

  static void deleteReminder(String id) {
    myReminders.value = myReminders.value.where((r) => r.id != id).toList();
  }

  static void saveNote(String plantId, String text) {
    final current = Map<String, String>.from(myNotes.value);
    current[plantId] = text;
    myNotes.value = current;
  }

  static void deleteNote(String plantId) {
    final current = Map<String, String>.from(myNotes.value);
    current.remove(plantId);
    myNotes.value = current;
  }
}

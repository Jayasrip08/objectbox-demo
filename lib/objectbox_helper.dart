import 'objectbox.g.dart';
import 'models/task.dart';

class ObjectBoxHelper {
  late final Store store;
  late final Box<Task> taskBox;

  ObjectBoxHelper._create(this.store) {
    taskBox = Box<Task>(store);
  }

  static Future<ObjectBoxHelper> create() async {
    final store = await openStore();
    return ObjectBoxHelper._create(store);
  }

  void addTask(Task task) {
    taskBox.put(task);
  }

  List<Task> getTasks() {
    return taskBox.getAll();
  }

  void updateTask(Task task) {
    taskBox.put(task);
  }

  void deleteTask(int id) {
    taskBox.remove(id);
  }
}

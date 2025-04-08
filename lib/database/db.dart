class DbEcotras {
  static List<Map<String, dynamic>> users = [
    {"id": 1, "username": "Moulay", "phone": "42027847", "password": "123456"},
    {"id": 2, "username": "sidaty", "phone": "38184282", "password": "123456"},
  ];
  static void addUser({
    required String username,
    required String phone,
    required String password,
  }) {
    int newId = users.isEmpty ? 1 : users.last["id"] + 1;
    users.add({
      "id": newId,
      "username": username,
      "phone": phone,
      "password": password,
    });
  }

  static Map<String, dynamic>? getUserByPhone(String phone) {
    try {
      return users.firstWhere((user) => user['phone'] == phone);
    } catch (e) {
      return null;
    }
  }

  static bool checkUser(String username, String password) {
    return users.any(
      (user) => user['phone'] == username && user['password'] == password,
    );
  }

  // ajout du voiture
  static List<Map<String, dynamic>> cars = [];
  static void addCar({
    required String ownerId,
    required String brand,
    required String model,
    required String fueltype,
    required String mileage,
    required String price,
    required String? status,
    List<String>? photos,
  }) {
    int newId = cars.isEmpty ? 1 : cars.last["id"] + 1;
    cars.add({
      "id": newId,
      "ownerId": ownerId,
      "brand": brand,
      "model": model,
      "fueltype": fueltype,
      "mileage": mileage,
      "price": price,
      "status": status ?? "Disponible",
      "photos": photos ?? [],
    });
  }

  static List<Map<String, dynamic>> getCarsByOwnerId(int ownerId) {
    return cars.where((car) => car['ownerId'] == ownerId).toList();
  }
}

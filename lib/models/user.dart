class User {
  final String id;
  final String name;
  final String email;
  final String phone;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
  });

  // Mock users for login
  static List<User> getMockUsers() {
    return [
      User(
        id: '1',
        name: 'John Doe',
        email: 'john@example.com',
        phone: '+1234567890',
      ),
      User(
        id: '2',
        name: 'Jane Smith',
        email: 'jane@example.com',
        phone: '+0987654321',
      ),
    ];
  }

  static User? authenticate(String email, String password) {
    // Mock authentication - accepts any email with password "password"
    if (password == 'password') {
      final users = getMockUsers();
      final user = users.firstWhere(
        (u) => u.email == email,
        orElse: () => User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: email.split('@')[0],
          email: email,
          phone: '+1234567890',
        ),
      );
      return user;
    }
    return null;
  }
}

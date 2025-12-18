import 'package:flutter/material.dart';
import '../service/auth_api.dart';
import '../model/user.dart';

class UserPage extends StatefulWidget {
  final String token;

  const UserPage({super.key, required this.token});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  User? user;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    user = await AuthApi().getProfile(widget.token);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F2FA),
      appBar: AppBar(
        title: const Text("User Profile"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: user == null
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Container(
                width: 600,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 15,
                      offset: Offset(0, 6),
                    )
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // AVATAR
                    CircleAvatar(
                      radius: 48,
                      backgroundImage: NetworkImage(user!.image),
                    ),
                    const SizedBox(height: 15),

                    // NAME
                    Text(
                      "${user!.firstName} ${user!.lastName}",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    // EMAIL
                    Text(
                      user!.email,
                      style: const TextStyle(color: Colors.grey),
                    ),

                    const SizedBox(height: 20),
                    const Divider(),

                    // INFO TABLE
                    infoRow("Email", user!.email),
                    infoRow("Phone", user!.phone),
                    infoRow("Age", user!.age.toString()),
                    infoRow("Gender", user!.gender),
                    infoRow("Birthdate", user!.birthDate),

                    const SizedBox(height: 20),
                    const Divider(),

                    const SizedBox(height: 10),
                    const Text(
                      "Token",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 8),

                    // TOKEN BOX
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: SelectableText(
                        widget.token,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}

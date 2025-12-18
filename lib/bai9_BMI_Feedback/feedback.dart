import 'package:flutter/material.dart';

class FeedbackPage extends StatefulWidget {
  const FeedbackPage({super.key});

  @override
  State<FeedbackPage> createState() => _FeedbackPageState();
}

class _FeedbackPageState extends State<FeedbackPage> {
  final _formKey = GlobalKey<FormState>();
  String? rating;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF7F7),

      appBar: AppBar(
        backgroundColor: Colors.orange,
        centerTitle: true,
        title: const Text(
          "Gửi phản hồi",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              // Họ tên
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Họ Tên",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập họ tên";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Đánh giá sao
              DropdownButtonFormField<String>(
                decoration: InputDecoration(
                  labelText: "Đánh giá sao",
                  prefixIcon: const Icon(Icons.star),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: ["1", "2", "3", "4", "5"]
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text("$e Sao"),
                        ))
                    .toList(),
                onChanged: (value) => rating = value,
                validator: (value) {
                  if (value == null) {
                    return "Vui lòng chọn số sao";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 25),

              // Nội dung góp ý
              TextFormField(
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: "Nội dung góp ý",
                  prefixIcon: const Icon(Icons.message),
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Vui lòng nhập nội dung góp ý";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              // Nút gửi phản hồi
              Center(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  icon: const Icon(Icons.send, color: Colors.white),
                  label: const Text(
                    "Gửi phản hồi",
                    style: TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Gửi thành công!")));
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

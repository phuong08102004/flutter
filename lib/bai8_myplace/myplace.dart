import 'package:flutter/material.dart';

class MyPlacePage extends StatelessWidget {
  const MyPlacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 8 - My Place'),
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return ListView(
      children: [
        block1(),
        block2(),
        block3(),
        block4(),
      ],
    );
  }

  Widget block1() {
    var src =
        "https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg";
    return Image.network(
      src,
      fit: BoxFit.cover,
    );
  }

  Widget block2() {
    var namePlace = "Hoang mạc";
    var addressPlace = "Châu Phi";
    var votePlace = "41";

    return Padding(
      padding: const EdgeInsets.all(30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                namePlace,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Text(addressPlace),
            ],
          ),
          Row(
            children: [
              const Icon(Icons.star, color: Colors.red),
              Text(votePlace),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
  var iconColor = Colors.blue;

  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      Column(children: [
        Icon(Icons.call, color: iconColor),
        const Text("Call"),
      ]),
      Column(children: [
        Icon(Icons.near_me, color: iconColor),
        const Text("Route"),
      ]),
      Column(children: [
        Icon(Icons.share, color: iconColor),
        const Text("Share"),
      ]),
    ],
  );
}


  Widget block4() {
    var data =
        "Đây là một đoạn văn mô tả địa điểm: sa mạc rộng lớn, hoang sơ và hùng vĩ.";
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 30, top: 20),
      child: Text(
        data,
        softWrap: true,
      ),
    );
  }
}

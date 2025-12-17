import 'package:flutter/material.dart';
import 'package:trilhaap/widgets/section_title.dart';

class ContentWidget extends StatelessWidget {
  const ContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Widget de conteudo")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          SectionTitle(title: "Text"),
          Text(
            "styled text",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text("default styled text"),

          Divider(),
          SectionTitle(title: "Image"),
          Image.network('https://picsum.photos/id/237/200/300', height: 240),
          Divider(),
          SectionTitle(title: "Icon"),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.favorite, color: Colors.red, size: 32),
              Icon(Icons.star, color: Colors.amber, size: 32),
              Icon(Icons.settings, color: Colors.blue, size: 32),
            ],
          ),
          Divider(),
          SectionTitle(title: "Elevated Button"),
          ElevatedButton(onPressed: () {}, child: Text("Clique aqui")),
        ],
      ),
    );
  }
}

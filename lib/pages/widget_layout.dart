import 'package:flutter/material.dart';
import 'package:trilhaap/widgets/section_title.dart';

class WidgetLayout extends StatelessWidget {
  const WidgetLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Layout Widget")),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          // Padding widget
          SectionTitle(title: "Padding"),
          Container(
            color: Colors.amberAccent,
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text("Text with inside padding of 20px"),
            ),
          ),
          // Alignment widget
          Divider(thickness: 2, indent: 50, endIndent: 50, color: Colors.teal),
          SectionTitle(title: "Align"),
          // for the align widget, it should be inside of a container
          Container(
            height: 80,
            color: Colors.amberAccent,
            child: Align(
              alignment: Alignment.topLeft,
              child: Text("Text Alignment"),
            ),
          ),
          // Center widget
          Divider(),
          SectionTitle(title: "Center"),
          Container(
            height: 80,
            color: Colors.amberAccent,
            child: Center(child: Text("Center text")),
          ),

          // SizedBox widget
          Divider(),
          SectionTitle(title: "SizedBox"),
          Column(
            children: [
              Text("Text above sizedBox"),
              SizedBox(
                height: 20,
              ), // used like a container but with no styling and better performance
              Text("Text below sizedbox"),
            ],
          ),
          // Expanded & Flexible (Column)
          Divider(),
          SectionTitle(title: "Expanded & Flexible (in Column)"),
          Container(
            height: 200,
            color: Colors.amberAccent,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    color: Colors.red,
                    child: Center(
                      child: Text(
                        "Expanded",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ),
                  ),
                ),
                Flexible(
                  flex: 2,
                  child: Container(
                    color: Colors.green,
                    child: Center(child: Text("Flexible flex 2")),
                  ),
                ),
                // Expanded & Flexible (Row)
                Divider(),
                SectionTitle(title: "Expanded & flexible (Row)"),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 50,
                        color: Colors.red,
                        child: Center(child: Text("Expanded")),
                      ),
                    ),
                    Flexible(
                      flex: 1,
                      child: Container(
                        height: 50,
                        color: Colors.green,
                        child: Center(child: Text("Flexible (flex 1)")),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

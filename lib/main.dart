import 'package:flutter/material.dart';
import 'package:trilhaap/pages/counting.dart';
import 'package:trilhaap/pages/parent_statefulcycle.dart';
import 'package:trilhaap/pages/widget_content.dart';
import 'package:trilhaap/pages/widget_layout.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      home: ListContents(),
    );
  }
}

class CatalogItem {
  final String title;
  final IconData icon;
  final String description;
  final Widget goToPage;

  const CatalogItem({
    required this.title,
    required this.icon,
    required this.description,
    required this.goToPage,
  });
}

class ListContents extends StatelessWidget {
  final List<CatalogItem> sections = [
    CatalogItem(
      title: "Widget Content",
      icon: Icons.text_fields,
      description: "Widget examples",
      goToPage: ContentWidget(),
    ),
    CatalogItem(
      title: "Layout Widget",
      icon: Icons.view_agenda,
      description: "Layout widgets examples",
      goToPage: WidgetLayout(),
    ),
    CatalogItem(
      title: "Life Cycles, Stateful cycle",
      icon: Icons.sync,
      description: "Understanding the life cycles of a widget",
      goToPage: ParentStatefulcycle(),
    ),
    CatalogItem(
      title: "Counting - setState",
      icon: Icons.refresh,
      description: "Counter example using setState and state management",
      goToPage: Counting(),
    ),
  ];

  ListContents({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Widget Catalog")),
      body: GridView.count(
        crossAxisCount: 2,
        padding: EdgeInsets.all(16),
        crossAxisSpacing: 16,
        childAspectRatio: 1,
        children: sections
            .map(
              (item) => GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.goToPage),
                ),
                child: Card(
                  elevation: 4,
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      children: [
                        Icon(item.icon, size: 48, color: Colors.blue),
                        Text(
                          item.title,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          item.description,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

// ElevatedButton(
//                 onPressed: () => Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => item.goToPage),
//                 ),
//                 child: Text(item.title),
//               ),

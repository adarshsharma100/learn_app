import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:learn_app/pages/courses/course_module/per_module.dart';

class Personal extends StatelessWidget {
  const Personal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 19, 19, 19),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text(
                'Personal Finance',
                style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 30,
              ),
              ListTile(
                title: Text("Module 1",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Introduction",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module1'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 2",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Key Components of Personal Finance",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module2'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 3",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Tools and Resources for Personal Finance",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module3'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 4",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Key Concepts in Personal Finance",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module4'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 5",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Developing Good Financial Habits",
                    style: const TextStyle(
                      fontSize: 18,
                      color: Color.fromARGB(255, 201, 201, 201),
                    )),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module5'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 6",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Real Life Application of Personal Finance",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module6'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 7",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Challenges in Personal Finance",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module7'),
                    ),
                  );
                },
              ),
              ListTile(
                title: Text("Module 8",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- The Benefits of Learning Finance Early",
                    style: const TextStyle(
                        fontSize: 18,
                        color: Color.fromARGB(255, 201, 201, 201))),
                trailing: Container(
                  width: 50,
                  height: 40,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Colors.grey.withOpacity(0.1),
                  ),
                  child: const Icon(CupertinoIcons.chevron_right,
                      size: 18, color: Color.fromARGB(255, 255, 255, 255)),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PermodPage(targetKey: 'Module8'),
                    ),
                  );
                },
              ),
              SizedBox(
                height: 100,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:learn_app/pages/login.dart';

class Out extends StatelessWidget {
  const Out({super.key});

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
                'OUTDOOR & SURVIVAL' '\n' 'SKILL',
                textAlign: TextAlign.center,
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
                  Navigator.push(context,
                      CupertinoPageRoute(builder: (context) => Login()));
                },
              ),
              ListTile(
                title: Text("Module 2",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text(
                    "- Key Components of Outdoor and Survival Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 3",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Benefits of Outdoor and Survival Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 4",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text(
                    "- Real-Life Applications of Outdoor and Survival Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 5",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle:
                    Text("- Tools and Resources for Learning Outdoor Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 6",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Challenges in Developing Outdoor Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 7",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text(
                    "- Tips for Mastering Outdoor and Survival Skills",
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
                  Navigator.pushNamed(context, '/qr');
                },
              ),
              ListTile(
                title: Text("Module 8",
                    style: const TextStyle(fontSize: 22, color: Colors.white)),
                subtitle: Text("- Advanced Problem-Solving in Survival",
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
                  Navigator.pushNamed(context, '/qr');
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

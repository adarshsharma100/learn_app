import 'package:flutter/material.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 60,
          centerTitle: true,
          title: Text('About Us',
              style: TextStyle(
                  fontSize: 30,
                  color: Colors.yellow,
                  fontWeight: FontWeight.bold)),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(30),
            bottomRight: Radius.circular(30),
          )),
          backgroundColor: Colors.black,
        ),
        backgroundColor: const Color.fromARGB(255, 19, 19, 19),
        body: ListView(
          children: [
            SizedBox(height: 20),
            Center(
              child: Text('Our Mission',
                  style: TextStyle(
                      fontSize: 35,
                      color: Colors.white,
                      fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Container(
                height: 1600,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  image: DecorationImage(
                    image: AssetImage('assets/images/about.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 50,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Container(
                        height: 1480,
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 20,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                'At Wisdomway, we are driven by the belief that education is the cornerstone of individual and societal progress. Our mission is to transcend the boundaries of traditional learning by creating a platform where individuals from all walks of life can access knowledge and skills that empower them to achieve their aspirations. In a rapidly evolving world, where innovation and adaptability are key to success, Wisdomway stands as a bridge between academic learning and real-world application, ensuring our learners are prepared to face the challenges of tomorrow.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                'We aim to inspire a passion for lifelong learning by offering a comprehensive array of resources that cater to diverse interests and needs. Whether it’s mastering a new skill, exploring creative pursuits, or deepening expertise in a chosen field, Wisdomway provides a supportive environment for learners to thrive. Our approach combines modern pedagogy with cutting-edge technology, fostering an engaging and personalized learning experience that adapts to the pace and style of each individual.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                'At the heart of Wisdomway is our unwavering commitment to inclusivity and accessibility. We envision a world where education is not a privilege but a right, where barriers to learning are removed, and everyone has the opportunity to unlock their full potential. Through collaboration with experts, educators, and innovators, we continuously expand our offerings to stay relevant in an ever-changing world.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                'Our mission extends beyond academic success; we strive to cultivate critical thinkers, problem-solvers, and compassionate leaders who can contribute meaningfully to society. By instilling values of curiosity, resilience, and innovation, we empower our learners not just to keep up with the world but to shape it. At Wisdomway, education is more than a path to success—it’s a journey toward transformation, self-discovery, and the betterment of humanity.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Center(
              child: Text(
                'Thank-You For Joining With Us',
                style: TextStyle(
                    fontSize: 23,
                    color: Colors.white,
                    fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 30,
            ),
            Container(
              height: 430,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30)),
                color: Colors.black,
              ),
              child: Column(
                children: [
                  Container(
                    height: 200,
                    child: Image.asset('assets/images/w.png'),
                  ),
                  Text(
                    'WISDOMWAY',
                    style: TextStyle(
                        fontSize: 35,
                        color: Colors.yellow,
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'WAY OF LEARNING',
                    style: TextStyle(fontSize: 25, color: Colors.white),
                  )
                ],
              ),
            ),
          ],
        ));
  }
}

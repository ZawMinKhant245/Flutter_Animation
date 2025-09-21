import 'package:flutter/material.dart';

@immutable
class Person {
  final String name;
  final int age;
  final String emoji;

  const Person({required this.name, required this.age, required this.emoji});
}

const people = [
  Person(name: 'John', age: 23, emoji: '🙋🏼‍'),
  Person(name: 'Jec', age: 34, emoji: '🧓'),
  Person(name: 'Jam', age: 18, emoji: '🙋🏼‍♀️'),
];

class HeroAnimation extends StatelessWidget {
  const HeroAnimation({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("People"),
        centerTitle: true,
      ),
      body: ListView.builder(
          itemCount: people.length,
          itemBuilder: (context, index) {
            final person = people[index];
            return ListTile(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => DetailsPage(person: person))),
              title: Text(person.name),
              subtitle: Text('${person.age} years'),
              leading: Hero(
                  tag: person.name,
                  child: Text(
                    person.emoji,
                    style: const TextStyle(fontSize: 24),
                  )),
              trailing: Icon(Icons.arrow_forward_ios),
            );
          }),
    );
  }
}

class DetailsPage extends StatelessWidget {
  final Person person;

  const DetailsPage({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 4,
        centerTitle: true,
        title: Hero(
            tag: person.name,
            flightShuttleBuilder: (
                BuildContext flightContext,
                Animation<double> animation,
                HeroFlightDirection flightDirection,
                BuildContext fromHeroContext,
                BuildContext toHeroContext,
            ){
              switch (flightDirection) {
                case HeroFlightDirection.push:
                  // TODO: Handle this case.
                  return Material(color: Colors.transparent,child: ScaleTransition(
                    scale: animation.drive(
                      Tween<double>(
                        begin: 0.0,
                        end: 1.0
                      ).chain(CurveTween(curve: Curves.fastOutSlowIn))
                    ),
                      child: toHeroContext.widget));
                case HeroFlightDirection.pop:
                  // TODO: Handle this case.
                  return Material(color:Colors.transparent,child: fromHeroContext.widget);
              }
            },
            child: Text(person.emoji, style: const TextStyle(fontSize: 24))),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Text(
              person.name,
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              '${person.age} years',
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

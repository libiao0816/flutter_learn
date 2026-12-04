import 'package:flutter/material.dart';

class Person {
  final int id;
  final String name;
  final String color;

  const Person({required this.id, required this.name, required this.color});
}

class Task4 extends StatefulWidget {
  const Task4({super.key});

  @override
  State<Task4> createState() => _Task4State();
}

class _Task4State extends State<Task4> {
  final List<Person> _names = [
    Person(id: 1, name: '张三', color: '0xFFFF0000'),
    Person(id: 2, name: '李四', color: '0xFF0000FF'),
    Person(id: 3, name: '王五', color: '0xFF00FF00'),
    Person(id: 4, name: '赵六', color: '0xFFFFFF00'),
  ];

  bool _useKey = true;

  void deletePerson(int id) {
    setState(() {
      _names.removeWhere((element) => element.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: [
        Row(
          children: [
            const Text('使用 ValueKey'),
            Switch(
              value: _useKey,
              onChanged: (value) {
                setState(() {
                  _useKey = value;
                });
              },
            ),
          ],
        ),
        ..._names.map(
          (e) => Item(
            key: _useKey ? ValueKey(e.id) : null,
            person: e,
            onDelete: deletePerson,
          ),
        ),
      ],
    );
  }
}

class Item extends StatefulWidget {
  final Person person;
  final ValueChanged<int> onDelete;

  const Item({super.key, required this.person, required this.onDelete});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _count++;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color: Color(int.parse(widget.person.color)),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text('${widget.person.name}：$_count'),
          ),
        ),
        TextButton(
          onPressed: () {
            widget.onDelete(widget.person.id);
          },
          child: Text('删除'),
        ),
      ],
    );
  }
}

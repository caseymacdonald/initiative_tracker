// import 'package:birdle/game.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
import 'package:initiative_tracker/initiative.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: InitiativePage());
  }
}

class InitiativePage extends StatefulWidget {
  const InitiativePage({super.key});

  @override
  State<InitiativePage> createState() => _InitiativePageState();
}

class _InitiativePageState extends State<InitiativePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Align(
          alignment: Alignment.center,
          child: Text('Initiative Tracker'),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.sort),
            tooltip: "Sort by Initiative",
            onPressed: () {
              setState(() {
                characters.sort((a, b) => b.init.compareTo(a.init));
                manuallyReordered = false;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Expanded(
              child: ReorderableListView(
                children: [
                  for (final character in characters)
                    Card(
                      key: ValueKey(character.id),
                      child: ListTile(
                        title: Text(character.name),
                        subtitle: Text(character.init.toString()),
                        trailing: IconButton(
                          padding: EdgeInsets.zero,
                          onPressed: () {
                            setState(() {
                              removeCharacter(character);
                            });
                          },
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ),
                    ),
                ],
                onReorderItem: (int oldIndex, int newIndex) {
                  setState(() {
                    final character = characters.removeAt(oldIndex);

                    characters.insert(newIndex, character);

                    manuallyReordered = true;
                  });
                },
              ),
            ),
            CharacterInput(
              onSubmitCharacter: (name, init) {
                setState(() {
                  addCharacter(name, init);
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CharacterRow extends StatelessWidget {
  const CharacterRow(
    this.character, {
    required this.onDeleteCharacter,
    super.key,
  });

  final Character character;
  final VoidCallback onDeleteCharacter;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5.0,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      character.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  character.init.toString(),
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              IconButton(
                padding: EdgeInsets.zero,
                onPressed: onDeleteCharacter,
                icon: const Icon(Icons.close_rounded),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class CharacterInput extends StatelessWidget {
  CharacterInput({super.key, required this.onSubmitCharacter});

  final void Function(String, int) onSubmitCharacter;

  final TextEditingController _nameEditingController = TextEditingController();
  final TextEditingController _initEditingController = TextEditingController();

  final FocusNode _focusNode = FocusNode();
  final FocusNode _initFocusNode = FocusNode();

  void _onSubmit() {
    onSubmitCharacter(
      _nameEditingController.text,
      int.parse(_initEditingController.text),
    );
    _nameEditingController.clear();
    _initEditingController.clear();
    _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    //UI
    return Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              maxLength: 20,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
              ),
              controller: _nameEditingController,
              autofocus: true,
              focusNode: _focusNode,
              onSubmitted: (_) {
                _initFocusNode.requestFocus();
              },
            ),
          ),
        ),
        SizedBox(
          width: 80,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              keyboardType: TextInputType.number,
              maxLength: 2,
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
              ),
              controller: _initEditingController,
              focusNode: _initFocusNode,
              onSubmitted: (_) {
                _onSubmit();
              },
            ),
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          onPressed: () {
            _onSubmit();
          },
          icon: const Icon(Icons.arrow_circle_up),
        ),
      ],
    );
  }
}

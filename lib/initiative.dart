

List<Character> characters = [];

bool manuallyReordered = false;

class Character {
    static int _nextId = 0;
    final int id;
    String name;
    int init;

    Character(this.name, this.init) : id = _nextId++;

    @override
    String toString() {
        return '$name ($init)';
    }
}


void addCharacter(String name, int init){
    Character character = Character(name, init);
    if (manuallyReordered == true){
      characters.add(character);
      return;
    }

    if(characters.isEmpty){
        characters.add(character);
    }

    else{
       for (int i=0; i<characters.length; i++){
            int c = characters[i].init;
            if(c < init){
                characters.insert(i, character);
                return;
            }
       }
       characters.add(character);
    }
}


void removeCharacter(Character character){
    characters.remove(character);
}
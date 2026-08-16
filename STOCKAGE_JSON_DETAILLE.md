# 💾 Stockage JSON - Guide Détaillé

## Table des matières
1. [Qu'est-ce que JSON?](#quest-ce-que-json)
2. [Fichier tasks.json](#fichier-tasksjson)
3. [Sérialisation (Objet → JSON)](#sérialisation)
4. [Désérialisation (JSON → Objet)](#désérialisation)
5. [Opérations de sauvegarde](#opérations-de-sauvegarde)

---

## Qu'est-ce que JSON?

### Définition
JSON = **JavaScript Object Notation**

Un format texte standardisé pour stocker et échanger des données.

### Pourquoi utiliser JSON?
✅ Lisible par les humains et les machines
✅ Lightweight (petit fichier)
✅ Universel (tous les langages le supportent)
✅ Facile à parser (convertir) en objets
✅ Bon pour la persistance (sauvegarder)

### Types JSON
```json
// String (texte)
"titre": "Étudier Dart"

// Number (nombre entier ou décimal)
"priorité": 2
"progression": 75.5

// Boolean (vrai/faux)
"isCompleted": true
"isCompleted": false

// Null (rien)
"completedAt": null

// Array (liste)
[1, 2, 3]
["Étudier", "Sport", "Cuisine"]

// Object (dictionnaire)
{
  "id": "123",
  "title": "Étudier"
}
```

---

## Fichier tasks.json

### Chemin du fichier

```
C:\Users\AMADOU OURY\Desktop\mon projet en dart\tasks.json
                                                     ↑
                                    Fichier créé automatiquement
```

### Créé automatiquement à la première exécution

```dart
// Dans TaskManager():
final directory = Directory.current.path;
// Résultat: C:\Users\AMADOU OURY\Desktop\mon projet en dart

tasksFile = File('$directory/tasks.json');
// Crée une référence au fichier tasks.json
// Le fichier n'existe pas encore
```

```dart
// Au premier saveTasks():
await tasksFile.writeAsString(jsonEncode(jsonData));
// Le fichier est créé avec le contenu JSON
```

### Contenu initial (fichier vide ou première tâche)

**Après ajout d'une tâche:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "description": "Apprendre la programmation asynchrone",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": null
  }
]
```

### Format complet avec plusieurs tâches

```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "description": "Apprendre async/await",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": null
  },
  {
    "id": "1692374518424",
    "title": "Faire du sport",
    "description": "30 minutes de course",
    "priority": "haut",
    "isCompleted": true,
    "createdAt": "2024-08-16T10:00:00.000Z",
    "completedAt": "2024-08-16T14:30:00.000Z"
  },
  {
    "id": "1692374518425",
    "title": "Lire",
    "description": "Fiction book",
    "priority": "faible",
    "isCompleted": false,
    "createdAt": "2024-08-16T08:00:00.000Z",
    "completedAt": null
  }
]
```

### Élément par élément

```json
{
  // ID UNIQUE: Timestamp de création (en millisecondes)
  "id": "1692374518423",
  
  // TITRE: Ce que fait la tâche
  "title": "Étudier Dart",
  
  // DESCRIPTION: Détails supplémentaires
  "description": "Apprendre async/await",
  
  // PRIORITÉ: faible, moyen ou haut
  "priority": "moyen",
  
  // STATUT: true = terminée, false = en attente
  "isCompleted": false,
  
  // DATE DE CRÉATION: Format ISO8601 (international)
  // 2024-08-16T14:35:18.423Z
  // Format: AAAA-MM-JJTHH:MM:SS.SSSZ
  // T = séparateur temps
  // Z = UTC/GMT
  "createdAt": "2024-08-16T14:35:18.423Z",
  
  // DATE DE COMPLÉTION: null = pas encore complétée
  "completedAt": null
}
```

---

## Sérialisation

### Définition
**Sérialisation** = Convertir un objet en chaîne JSON

### Processus complet

#### Étape 1: Objet Task en mémoire
```dart
Task task = Task(
  id: "1692374518423",
  title: "Étudier Dart",
  description: "Apprendre async/await",
  priority: Priority.moyen,
  isCompleted: false,
  createdAt: DateTime(2024, 8, 16, 14, 35, 18),
  completedAt: null,
);
```

#### Étape 2: Convertir en Map (toJson)
```dart
Map<String, dynamic> json = task.toJson();

// Résultat:
{
  'id': '1692374518423',
  'title': 'Étudier Dart',
  'description': 'Apprendre async/await',
  'priority': 'moyen',  // Priority.moyen.toString().split('.').last
  'isCompleted': false,
  'createdAt': '2024-08-16T14:35:18.423Z',  // .toIso8601String()
  'completedAt': null
}
```

#### Étape 3: Convertir en chaîne JSON (jsonEncode)
```dart
String jsonString = jsonEncode(json);

// Résultat:
'{"id":"1692374518423","title":"Étudier Dart",...}'
```

### Code de toJson() expliqué

```dart
Map<String, dynamic> toJson() {
  return {
    // Chaîne → chaîne (facile)
    'id': id,  // '1692374518423'
    'title': title,  // 'Étudier Dart'
    'description': description,  // 'Apprendre...'
    
    // Enum → chaîne (conversion nécessaire)
    'priority': priority.toString().split('.').last,
    // Priority.moyen.toString() = 'Priority.moyen'
    // .split('.') = ['Priority', 'moyen']
    // .last = 'moyen'
    
    // Boolean → boolean (facile)
    'isCompleted': isCompleted,  // false
    
    // DateTime → chaîne ISO8601
    'createdAt': createdAt.toIso8601String(),
    // DateTime(2024, 8, 16) → '2024-08-16T14:35:18.423Z'
    
    // Nullable DateTime → chaîne ou null
    'completedAt': completedAt?.toIso8601String(),
    // Si null → null
    // Si Date → '2024-08-16T14:35:18.423Z'
  };
}
```

### Flux complet de sauvegarde

```
List<Task> tasks = [Task1, Task2, Task3]
        ↓ (toJson sur chaque task)
List<Map> = [Map1, Map2, Map3]
        ↓ (jsonEncode)
String = '[{"id":"123",...}, {"id":"124",...}, ...]'
        ↓ (writeAsString)
Fichier tasks.json
```

---

## Désérialisation

### Définition
**Désérialisation** = Convertir une chaîne JSON en objet

### Processus complet

#### Étape 1: Lire la chaîne du fichier
```dart
String fileContent = await tasksFile.readAsString();

// Résultat (si 2 tâches):
'[{"id":"123","title":"Etudier","isCompleted":false},{"id":"124",...}]'
```

#### Étape 2: Parser en objets Dart (jsonDecode)
```dart
List<dynamic> jsonList = jsonDecode(fileContent);

// Résultat:
[
  {'id': '123', 'title': 'Etudier', 'isCompleted': false, ...},
  {'id': '124', 'title': 'Sport', 'isCompleted': true, ...}
]
```

#### Étape 3: Convertir en Task objects (fromJson)
```dart
List<Task> tasks = jsonList.map((item) => Task.fromJson(item)).toList();

// Résultat:
[
  Task(id: '123', title: 'Etudier', isCompleted: false, ...),
  Task(id: '124', title: 'Sport', isCompleted: true, ...)
]
```

### Code de fromJson() expliqué

```dart
factory Task.fromJson(Map<String, dynamic> json) {
  return Task(
    // Chaîne → chaîne (facile)
    id: json['id'],  // '1692374518423'
    title: json['title'],  // 'Étudier Dart'
    description: json['description'],  // 'Apprendre...'
    
    // Chaîne → Enum (conversion nécessaire)
    priority: _priorityFromString(json['priority'] ?? 'moyen'),
    // Résultat: Priority.moyen (exemple)
    
    // Boolean → boolean (facile)
    isCompleted: json['isCompleted'],  // false
    
    // Chaîne ISO8601 → DateTime
    createdAt: DateTime.parse(json['createdAt']),
    // '2024-08-16T14:35:18.423Z' → DateTime(2024, 8, 16)
    
    // Nullable: Chaîne ou null → DateTime ou null
    completedAt: json['completedAt'] != null 
        ? DateTime.parse(json['completedAt']) 
        : null,
    // Si null → null
    // Si chaîne → DateTime parsée
  );
}
```

### Flux complet de chargement

```
Fichier tasks.json
'[{"id":"123",...}, {"id":"124",...}, ...]'
        ↓ (readAsString)
String = '[{"id":"123",...}, ...]'
        ↓ (jsonDecode)
List<dynamic> = [Map1, Map2, ...]
        ↓ (map + fromJson)
List<Task> = [Task1, Task2, ...]
```

---

## Opérations de sauvegarde

### saveTasks() - Écrire dans le fichier

```dart
Future<void> saveTasks() async {
  try {
    // 1. Convertir tous les Tasks en Maps JSON
    final jsonData = tasks.map((task) => task.toJson()).toList();
    // tasks = [Task1, Task2, Task3]
    // tasks.map() = [Map1, Map2, Map3]
    // .toList() = List<Map>
    
    // 2. Convertir la liste en chaîne JSON
    // jsonEncode(): Combine tous les Maps en une chaîne
    // Résultat: '[{...}, {...}, {...}]'
    
    // 3. Écrire dans le fichier
    // await tasksFile.writeAsString(...):
    // - Crée le fichier s'il n'existe pas
    // - Le remplace s'il existe
    // - Attend que l'écriture soit complète
    await tasksFile.writeAsString(jsonEncode(jsonData));
    
    print('✓ Tâches sauvegardées');
  } catch (e) {
    print('✗ Erreur lors de la sauvegarde: $e');
  }
}
```

### loadTasks() - Lire depuis le fichier

```dart
Future<void> loadTasks() async {
  try {
    // 1. Vérifier que le fichier existe
    if (await tasksFile.exists()) {
      // 2. Lire le fichier complètement
      // readAsString(): Retourne la chaîne entière
      // await: Attendre que la lecture soit complète
      final content = await tasksFile.readAsString();
      // Résultat: '[{...}, {...}]'
      
      // 3. Parser la chaîne JSON
      // jsonDecode(): Convertir '[{...}]' en List<dynamic>
      final List<dynamic> jsonData = jsonDecode(content);
      // Résultat: [Map1, Map2, ...]
      
      // 4. Convertir chaque Map en Task
      // map(): Appliquer une fonction à chaque élément
      // (item) => Task.fromJson(item): Convertir Map → Task
      // toList(): Créer une List
      tasks = jsonData.map((item) => Task.fromJson(item)).toList();
      
      print('✓ ${tasks.length} tâche(s) chargée(s)');
    } else {
      // Fichier n'existe pas (première exécution)
      tasks = [];
      print('✓ Nouveau fichier de tâches créé');
    }
  } catch (e) {
    print('Erreur lors du chargement: $e');
    tasks = [];
  }
}
```

---

## Cycle complet de vie

### 1. Première exécution du programme

```
Program démarre
  → TaskManager() créé
    → tasksFile pointe vers tasks.json
  → loadTasks() appelé
    → Le fichier n'existe pas
    → tasks = []
    → Affiche: "✓ Nouveau fichier de tâches créé"
  → Menu s'affiche
```

### 2. Utilisateur ajoute une tâche

```
Utilisateur choisit: "1"
  → TaskManager.addTask("Étudier", "Dart", Priority.moyen)
    → Crée un nouveau Task
    → tasks.add(newTask)
    → Appelle saveTasks()
      → Convertit Task → JSON
      → jsonEncode() → chaîne JSON
      → writeAsString() → écrit dans tasks.json
      → Fichier est créé!
    → Affiche: "✓ Tâche ajoutée"
```

### 3. Fichier tasks.json est créé

Le fichier contient:
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier",
    "description": "Dart",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": null
  }
]
```

### 4. Utilisateur quitte et relance

```
Nouveau program démarre
  → TaskManager() créé
  → loadTasks() appelé
    → Le fichier existe!
    → readAsString() → lit '[{...}]'
    → jsonDecode() → [Map1]
    → map(Task.fromJson) → [Task1]
    → tasks = [Task1]
    → Affiche: "✓ 1 tâche(s) chargée(s)"
  → LA TÂCHE EST TOUJOURS LÀ!
```

---

## Points clés à retenir

### Sérialisation (Objet → JSON)
```
Task object → Map → JSON string → File
(mémoire)         (texte)        (disque)
```

### Désérialisation (JSON → Objet)
```
File → JSON string → Map → Task object
(disque) (texte)         (mémoire)
```

### Ordre des opérations
1. **Ajouter/Modifier** en mémoire (List<Task>)
2. **Appeler saveTasks()** pour persister
3. **Données maintenant sauvegardées** dans tasks.json
4. **Au redémarrage**, loadTasks() restaure les données

### Les trois équipes en Dart

```dart
// SÉRIALISATION
json['id'] = task.id;  // Objet → JSON
toJson() → Map        // Helper method

jsonEncode(map)       // Map → String

// DÉSÉRIALISATION
jsonDecode(string)    // String → Map

Task.fromJson(map)    // Map → Objet
task = json['id']
```

### Sans oublier

✅ **Toujours `await`** les opérations fichier
✅ **Toujours appeler `saveTasks()`** après modification
✅ **Toujours appeler `loadTasks()`** au démarrage
✅ **Toujours utiliser try-catch** pour les I/O
✅ **Le fichier JSON est une source de vérité** (single source of truth)

---

## Exercices

### Exercice 1: Prédire le JSON
```dart
Task task = Task(
  id: "123",
  title: "Apprendre JSON",
  description: "Comprendre la sérialisation",
  priority: Priority.haut,
  isCompleted: true,
  createdAt: DateTime(2024, 8, 16, 10, 0),
  completedAt: DateTime(2024, 8, 16, 12, 0),
);

// Q: Quel JSON produit task.toJson()?
```

### Exercice 2: Identifier l'erreur
```dart
// Problème: Les données disparaissent!
Future<void> completeTask(int index) async {
  tasks[index].isCompleted = true;
  // Oubli: await saveTasks() !
  print('✓ Complétée');
}

// Q: Que se passe-t-il?
// R: Les données changeront en mémoire mais pas dans le fichier
```

### Exercice 3: Flux de chargement
```
Fichier tasks.json contient:
[{"id":"123", "title":"Étudier", "isCompleted":false}]

Au démarrage, loadTasks():
1. ? (Étape 1)
2. ? (Étape 2)
3. ? (Étape 3)
4. tasks = [Task1]

Q: Quelles sont les 3 étapes?
```

Bon apprentissage! 📚

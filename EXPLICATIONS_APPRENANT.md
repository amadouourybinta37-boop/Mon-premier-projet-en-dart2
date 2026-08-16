# 📚 Guide Explicatif pour Apprenants - Gestion des Tâches en Dart

## Table des matières
1. [Concepts clés](#concepts-clés)
2. [Marquer une tâche comme terminée](#marquer-une-tâche-comme-terminée)
3. [Supprimer une tâche](#supprimer-une-tâche)
4. [Stockage JSON](#stockage-json)
5. [Asynchrone vs Synchrone](#asynchrone-vs-synchrone)

---

## Concepts clés

### 1. **Index d'une liste**
```
Liste de tâches:      ["Étudier", "Faire sport", "Cuisiner"]
Les indices:          [    0    ,      1      ,      2     ]
```

⚠️ **Les indices commencent à 0, pas à 1!**
- Position 0 = première tâche
- Position 1 = deuxième tâche
- Position 2 = troisième tâche

### 2. **Null en Dart**
```dart
String? maybeString;  // Peut être null ou une chaîne
String definitelyString = "Hello";  // Ne peut jamais être null

// Vérifier si c'est null:
if (maybeString != null) {
  print(maybeString);  // Utiliser la valeur
}
```

### 3. **Asynchrone (async/await)**
```dart
// SYNCHRONE: Le programme attend
print("Ligne 1");
Thread.sleep(2000); // Attendre 2 secondes
print("Ligne 2");

// ASYNCHRONE: Le programme continue
print("Ligne 1");
await someAsyncOperation(); // Faire quelque chose qui prend du temps
print("Ligne 2");
// Entre "Ligne 1" et "Ligne 2", d'autres choses peuvent se passer
```

---

## Marquer une tâche comme terminée

### Code avec explications

```dart
/// Méthode pour marquer une tâche comme complétée
Future<void> completeTask(int index) async {
  // Étape 1: VALIDER L'INDEX
  if (index < 0 || index >= tasks.length) {
    print('✗ Tâche non trouvée');
    return; // Arrête la fonction
  }
  
  // Étape 2: MODIFIER LA TÂCHE
  tasks[index].isCompleted = true;  // Marquer comme complétée
  tasks[index].completedAt = DateTime.now();  // Enregistrer l'heure
  
  // Étape 3: SAUVEGARDER (TRÈS IMPORTANT!)
  await saveTasks();  // Écrire dans tasks.json
  
  // Étape 4: CONFIRMER À L'UTILISATEUR
  print('✓ Tâche marquée comme complétée');
}
```

### Exemple d'utilisation en CLI

```
👉 Entrez votre choix: 5

      ⏳ TÂCHES EN ATTENTE
1. [○] Étudier Dart
2. [○] Faire du sport

Numéro de la tâche à marquer complétée: 1
✓ Tâche marquée comme complétée: "Étudier Dart"
```

### Ce qui se passe dans le fichier tasks.json

**Avant:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "isCompleted": false,
    "completedAt": null
  }
]
```

**Après:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "isCompleted": true,
    "completedAt": "2024-08-16T14:35:18.423Z"
  }
]
```

### Points clés à retenir
✅ L'index doit toujours être validé (entre 0 et tasks.length-1)
✅ `await saveTasks()` est CRUCIAL pour la persistance
✅ `DateTime.now()` enregistre l'heure actuelle
✅ Sans `await`, les données sont perdues au redémarrage

---

## Supprimer une tâche

### Code avec explications

```dart
/// Méthode pour supprimer une tâche
Future<void> deleteTask(int index) async {
  // Étape 1: VALIDER L'INDEX
  if (index < 0 || index >= tasks.length) {
    print('✗ Tâche non trouvée');
    return;
  }
  
  // Étape 2: SAUVEGARDER LE TITRE AVANT DE SUPPRIMER
  // Pourquoi? Car après removeAt(), on ne peut plus y accéder!
  final title = tasks[index].title;
  
  // Étape 3: SUPPRIMER DE LA LISTE
  tasks.removeAt(index);  // Enlever complètement
  
  // Étape 4: SAUVEGARDER DANS LE FICHIER JSON
  await saveTasks();  // Rendre la suppression permanente!
  
  // Étape 5: CONFIRMER AVEC LE TITRE SAUVEGARDÉ
  print('✓ Tâche supprimée: "$title"');
}
```

### Exemple visuel de removeAt()

```
AVANT: ["Tâche 1", "Tâche 2", "Tâche 3"]
       [Index 0] [Index 1] [Index 2]

removeAt(1)  // Supprimer l'index 1

APRÈS:  ["Tâche 1", "Tâche 3"]
        [Index 0] [Index 1]
```

⚠️ **Les indices se réajustent après la suppression!**

### Exemple d'utilisation en CLI

```
👉 Entrez votre choix: 6

     📋 LISTE DES TÂCHES
1. [○] Étudier Dart
2. [○] Faire du sport
3. [○] Cuisiner

Numéro de la tâche à supprimer: 2
✓ Tâche supprimée: "Faire du sport"

// Maintenant:
1. [○] Étudier Dart
2. [○] Cuisiner  (était à l'index 2, maintenant à l'index 1!)
```

### Ce qui se passe dans le fichier tasks.json

**Avant:**
```json
[
  {"id": "123", "title": "Étudier Dart"},
  {"id": "124", "title": "Faire du sport"},
  {"id": "125", "title": "Cuisiner"}
]
```

**Après (après suppression de l'index 1):**
```json
[
  {"id": "123", "title": "Étudier Dart"},
  {"id": "125", "title": "Cuisiner"}
]
```

### Points clés à retenir
✅ Sauvegarder le titre AVANT de supprimer
✅ `removeAt(index)` supprime complètement
✅ `await saveTasks()` rend la suppression PERMANENTE
✅ Une suppression n'est pas annulable facilement
✅ Les indices se réajustent automatiquement

---

## Stockage JSON

### Qu'est-ce que JSON?

JSON = "JavaScript Object Notation" (Format d'échange de données)

**Avantages:**
✅ Lisible par les humains
✅ Facile à parser (convertir) en objets Dart
✅ Support universel (tous les langages le comprennent)
✅ Format standard pour la persistence

### Structure du fichier tasks.json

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
  }
]
```

### Processus de sauvegarde (Sérialisation)

```
Objet Task en mémoire:
  Task(
    id: "123",
    title: "Étudier",
    isCompleted: false
  )
        ↓ (Task.toJson())
  Map<String, dynamic>
  {
    "id": "123",
    "title": "Étudier",
    "isCompleted": false
  }
        ↓ (jsonEncode())
  Chaîne JSON
  '{"id":"123","title":"Étudier","isCompleted":false}'
        ↓ (File.writeAsString())
  Fichier tasks.json sur le disque
```

### Code détaillé de saveTasks()

```dart
Future<void> saveTasks() async {
  try {
    // Étape 1: Convertir chaque Task en JSON
    // tasks.map(): Transformer chaque élément
    // (task) => task.toJson(): Chaque task devient un Map JSON
    // .toList(): Créer une liste de ces Maps
    final jsonData = tasks.map((task) => task.toJson()).toList();
    // Résultat: [{"id":"123", ...}, {"id":"124", ...}]
    
    // Étape 2: Convertir la liste en chaîne JSON
    // jsonEncode(): Transformer [Map, Map] en chaîne JSON valide
    // Format:
    // [
    //   {"id":"123", ...},
    //   {"id":"124", ...}
    // ]
    
    // Étape 3: Écrire dans le fichier
    // await tasksFile.writeAsString(...): Écrire la chaîne JSON
    // writeAsString(): 
    //   - Crée le fichier s'il n'existe pas
    //   - Le remplace s'il existe déjà
    // await: Attendre que l'écriture soit complète (I/O opération)
    await tasksFile.writeAsString(jsonEncode(jsonData));
    
    print('✓ Tâches sauvegardées');
  } catch (e) {
    // Si une erreur se produit:
    // - Pas de permission disque
    // - Disque plein
    // - Fichier verrouillé
    print('✗ Erreur lors de la sauvegarde: $e');
  }
}
```

### Processus de chargement (Désérialisation)

```
Fichier tasks.json sur le disque
  '{"id":"123","title":"Étudier"}'
        ↓ (File.readAsString())
  Chaîne JSON
  '{"id":"123","title":"Étudier"}'
        ↓ (jsonDecode())
  Map<String, dynamic>
  {
    "id": "123",
    "title": "Étudier"
  }
        ↓ (Task.fromJson())
  Objet Task en mémoire
  Task(
    id: "123",
    title: "Étudier",
    ...
  )
```

### Points clés à retenir
✅ JSON est un format texte lisible
✅ `toJson()` convertit un objet en Map
✅ `fromJson()` convertit un Map en objet
✅ `jsonEncode()` crée la chaîne finale
✅ `jsonDecode()` parse la chaîne JSON
✅ La sauvegarde n'est jamais "gratuite" (prend du temps)

---

## Asynchrone vs Synchrone

### Différence essentielle

```dart
// SYNCHRONE (sans async)
void syncOperation() {
  print("Démarrage");
  Thread.sleep(3000); // Blocage: tout s'arrête
  print("Fin");
}

// ASYNCHRONE (avec async)
Future<void> asyncOperation() async {
  print("Démarrage");
  await Future.delayed(Duration(seconds: 3)); // Attendre sans bloquer
  print("Fin");
  // Pendant ces 3 secondes, le reste du programme peut s'exécuter!
}
```

### Pourquoi async/await pour les fichiers?

```dart
// Les opérations fichier prennent du temps:
// - Lire 1 MB: ~1ms
// - Écrire 1 MB: ~2ms
// - Accès réseau: ~100ms (beaucoup plus!)

// SANS async: Le programme gèle pendant ce temps
// AVEC async: Le programme continue, libère l'écran
```

### Comprendre await

```dart
// await: "Attendre que cette opération finisse"
// async: "Cette fonction peut avoir des await"

Future<void> example() async {
  print("1");
  
  // Attendre 2 secondes
  await Future.delayed(Duration(seconds: 2));
  
  print("2");  // Affiché après 2 secondes
}

// Appel:
example(); // Lance l'opération
// "1" s'affiche immédiatement
// "2" s'affiche après 2 secondes
```

### Dans notre app

```dart
// Sauvegarder un fichier = opération I/O
await saveTasks();  // "Attendre que le fichier soit écrit"

// Charger un fichier = opération I/O
await loadTasks();  // "Attendre que le fichier soit lu"

// Marquer complétée = incluant une sauvegarde
await completeTask(0);  // Attendre la sauvegarde

// Supprimer = incluant une sauvegarde
await deleteTask(0);  // Attendre la sauvegarde
```

### Points clés à retenir
✅ `async` = la fonction peut contenir des `await`
✅ `await` = attendre une opération asynchrone
✅ `Future` = un résultat qui arrivera plus tard
✅ Les opérations fichier doivent être asynchrones
✅ `await saveTasks()` est crucial pour la persistance

---

## Résumé: Flux complet

### Ajout d'une tâche
```
Utilisateur entre: "1"
  → TaskManager.addTask("Étudier", "Dart", Priority.moyen)
    → Créer Task avec nouveau ID
    → Ajouter à List<Task>
    → Appeler saveTasks()
      → Convertir Task → JSON
      → Écrire dans tasks.json
      → Afficher "✓ Tâche ajoutée"
```

### Complétion d'une tâche
```
Utilisateur entre: "5" puis "1"
  → TaskManager.completeTask(0)
    → Valider index 0
    → tasks[0].isCompleted = true
    → tasks[0].completedAt = DateTime.now()
    → Appeler saveTasks()
      → Convertir Task → JSON
      → Écrire dans tasks.json
      → Afficher "✓ Tâche marquée comme complétée"
    → Données persistent au redémarrage!
```

### Suppression d'une tâche
```
Utilisateur entre: "6" puis "1"
  → TaskManager.deleteTask(0)
    → Valider index 0
    → Sauvegarder title = tasks[0].title
    → tasks.removeAt(0)
    → Appeler saveTasks()
      → Convertir Task → JSON (sans la tâche 0!)
      → Écrire dans tasks.json
      → Afficher "✓ Tâche supprimée: ..."
    → Données persistent au redémarrage!
```

---

## Exercices pratiques

### Exercice 1: Comprendre les indices
```
Liste actuelle:
1. Étudier Dart
2. Faire du sport
3. Cuisiner

Q: Quel est l'index de "Faire du sport"?
R: 1 (pas 2!)

Q: Si je supprime l'index 1, qui devient l'index 1?
R: "Cuisiner" (était 2, devient 1)
```

### Exercice 2: Prédire les modifications
```dart
tasks = ["A", "B", "C", "D"];

// Q: Après removeAt(2), quelle est la liste?
// R: ["A", "B", "D"]

// Q: Quel est l'index de "D"?
// R: 2 (était 3)
```

### Exercice 3: Trace l'exécution
```dart
Future<void> completeTask(int index) async {
  if (index < 0 || index >= tasks.length) {
    print('✗ Tâche non trouvée');
    return;
  }
  tasks[index].isCompleted = true;
  tasks[index].completedAt = DateTime.now();
  await saveTasks();
  print('✓ Tâche marquée comme complétée');
}

// Q: Que se passe-t-il si completeTask(10) avec 3 tâches?
// R: Affiche "✗ Tâche non trouvée" puis arrête (return)
```

---

## Conseils pour l'apprentissage

1. **Lisez les commentaires dans le code** - Ils expliquent chaque ligne!
2. **Testez avec des impressions** - Utilisez `print()` pour déboguer
3. **Comprenez async/await** - C'est crucial en Dart
4. **Validez toujours les indices** - Évitez les crashes
5. **N'oubliez jamais `await saveTasks()`** - Sinon les données disparaissent
6. **Utilisez un visualiseur JSON** - Regardez tasks.json après chaque opération
7. **Expérimentez** - Modifiez le code et voyez ce qui se passe

Bon apprentissage! 🚀

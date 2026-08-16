# 📄 Exemples de fichier tasks.json

## Contenu après différentes opérations

### Cas 1: Après ajout d'une première tâche

**Opération effectuée:**
```
Utilisateur choisit: 1
Titre: Apprendre Dart
Description: Maîtriser async/await
Priorité: Moyen
```

**Contenu tasks.json:**
```json
[
  {
    "id": "1692374518423",
    "title": "Apprendre Dart",
    "description": "Maîtriser async/await",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": null
  }
]
```

**Explication:**
- Un tableau JSON avec UN objet
- `id` généré automatiquement (timestamp)
- `priority` au format texte ("moyen")
- `isCompleted` = false (nouvelle tâche)
- `completedAt` = null (pas encore complétée)

---

### Cas 2: Après ajout de 3 tâches (priorités variées)

**Opérations:**
1. Ajouter "Étudier Dart" (Priorité: Haut)
2. Ajouter "Faire du sport" (Priorité: Moyen)
3. Ajouter "Lire fiction" (Priorité: Faible)

**Contenu tasks.json:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "description": "Apprendre la programmation",
    "priority": "haut",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": null
  },
  {
    "id": "1692374518424",
    "title": "Faire du sport",
    "description": "30 minutes de course",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:40:25.500Z",
    "completedAt": null
  },
  {
    "id": "1692374518425",
    "title": "Lire fiction",
    "description": "Roman de science-fiction",
    "priority": "faible",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:45:10.750Z",
    "completedAt": null
  }
]
```

**Points à noter:**
- Les IDs sont différents (timestamps augmentent)
- Les priorités sont variées
- Toutes les tâches sont incomplètes (isCompleted: false)

---

### Cas 3: Après complétion de la première tâche

**Opération:**
```
Utilisateur choisit: 5
Numéro de la tâche: 1
```

**Contenu tasks.json:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "description": "Apprendre la programmation",
    "priority": "haut",
    "isCompleted": true,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": "2024-08-16T15:10:45.200Z"
  },
  {
    "id": "1692374518424",
    "title": "Faire du sport",
    "description": "30 minutes de course",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:40:25.500Z",
    "completedAt": null
  },
  {
    "id": "1692374518425",
    "title": "Lire fiction",
    "description": "Roman de science-fiction",
    "priority": "faible",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:45:10.750Z",
    "completedAt": null
  }
]
```

**Modifications:**
- `isCompleted: true` (était false)
- `completedAt: "2024-08-16T15:10:45.200Z"` (timestamp actuel)
- Les autres tâches sont inchangées

---

### Cas 4: Après suppression de la deuxième tâche

**Opération:**
```
Utilisateur choisit: 6
Numéro de la tâche: 2
```

**Contenu tasks.json:**
```json
[
  {
    "id": "1692374518423",
    "title": "Étudier Dart",
    "description": "Apprendre la programmation",
    "priority": "haut",
    "isCompleted": true,
    "createdAt": "2024-08-16T14:35:18.423Z",
    "completedAt": "2024-08-16T15:10:45.200Z"
  },
  {
    "id": "1692374518425",
    "title": "Lire fiction",
    "description": "Roman de science-fiction",
    "priority": "faible",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:45:10.750Z",
    "completedAt": null
  }
]
```

**Modifications:**
- La tâche "Faire du sport" a été supprimée
- Le tableau n'a maintenant que 2 éléments
- Les tâches restantes sont inchangées

---

### Cas 5: État final après plusieurs opérations

**Scénario complet:**
1. Ajouter 4 tâches variées
2. Compléter les tâches 1 et 3
3. Supprimer la tâche 2
4. Ajouter une nouvelle tâche

**Contenu tasks.json:**
```json
[
  {
    "id": "1692374518423",
    "title": "Projet Dart",
    "description": "Terminer l'app CLI",
    "priority": "haut",
    "isCompleted": true,
    "createdAt": "2024-08-16T09:00:00.000Z",
    "completedAt": "2024-08-16T12:30:00.000Z"
  },
  {
    "id": "1692374518425",
    "title": "Réviser JSON",
    "description": "Comprendre la sérialisation",
    "priority": "haut",
    "isCompleted": true,
    "createdAt": "2024-08-16T10:00:00.000Z",
    "completedAt": "2024-08-16T13:45:00.000Z"
  },
  {
    "id": "1692374518426",
    "title": "Lire documentation",
    "description": "Async/await en Dart",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T11:00:00.000Z",
    "completedAt": null
  },
  {
    "id": "1692374518427",
    "title": "Pratiquer delete()",
    "description": "Implémenter la suppression",
    "priority": "moyen",
    "isCompleted": false,
    "createdAt": "2024-08-16T14:00:00.000Z",
    "completedAt": null
  }
]
```

**Ce que vous remarquez:**
- 4 tâches (2 originales supprimées, 1 ajoutée)
- 2 tâches complétées (isCompleted: true, completedAt rempli)
- 2 tâches en attente (isCompleted: false, completedAt: null)
- Les priorités "haut" apparaissent en premier lors du tri

---

## Édition manuelle de tasks.json

### ⚠️ ATTENTION
**Ne modifiez tasks.json que si:**
- Vous savez ce que vous faites
- Vous respectez la syntaxe JSON exacte
- Vous fermez l'app avant de modifier

### Format JSON à respecter
```json
[
  { "id": "...", "title": "...", ... },
  { "id": "...", "title": "...", ... }
]
```

### Erreurs courantes
```json
// ❌ ERREUR: Virgule manquante après l'objet
[
  { "id": "123", "title": "Tâche 1" }
  { "id": "124", "title": "Tâche 2" }
]

// ✅ CORRECT: Virgule ajoutée
[
  { "id": "123", "title": "Tâche 1" },
  { "id": "124", "title": "Tâche 2" }
]
```

```json
// ❌ ERREUR: Guillemets manquants
{
  id: "123",
  title: Tâche 1
}

// ✅ CORRECT: Tous les clés et valeurs quoted
{
  "id": "123",
  "title": "Tâche 1"
}
```

```json
// ❌ ERREUR: Commentaires (JSON ne les supporte pas)
{
  "id": "123",  // Mon ID
  "title": "Tâche 1"
}

// ✅ CORRECT: Pas de commentaires en JSON
{
  "id": "123",
  "title": "Tâche 1"
}
```

---

## Importer des données existantes

### Créer un fichier tasks.json initial

Si vous avez des données existantes, créez le fichier avec ce format:

```json
[
  {
    "id": "1692374518423",
    "title": "Tâche 1",
    "description": "Description 1",
    "priority": "haut",
    "isCompleted": false,
    "createdAt": "2024-08-16T10:00:00.000Z",
    "completedAt": null
  }
]
```

**Champs obligatoires:**
- `id`: Chaîne unique (suggestion: timestamp)
- `title`: Chaîne (le titre)
- `description`: Chaîne (peut être vide: "")
- `priority`: "faible", "moyen" ou "haut"
- `isCompleted`: true ou false
- `createdAt`: Format ISO8601 (exemple: "2024-08-16T10:00:00.000Z")
- `completedAt`: Format ISO8601 ou null

### Exporter et partager

1. Copiez le fichier `tasks.json`
2. Envoyez-le à quelqu'un d'autre
3. Ils le collent dans leur dossier du projet
4. Au redémarrage de l'app, toutes les tâches sont chargées!

---

## Visualiser le JSON

### Avec VS Code
1. Ouvrir le fichier `tasks.json`
2. VS Code ajoute automatiquement la coloration syntaxique
3. C'est facile à lire!

### Avec un validateur JSON
Visitez https://jsonlint.com/ et collez votre JSON pour vérifier qu'il est valide

### Avec Python
```python
import json

with open('tasks.json', 'r', encoding='utf-8') as f:
    data = json.load(f)
    print(json.dumps(data, indent=2, ensure_ascii=False))
```

### Avec Dart
```dart
import 'dart:convert';
import 'dart:io';

void main() {
  final file = File('tasks.json');
  final content = file.readAsStringSync();
  final data = jsonDecode(content);
  print(jsonEncode(data));  // Affiche le JSON formaté
}
```

---

## Statistiques depuis JSON

### Compter les tâches complétées
```dart
final json = jsonDecode(await file.readAsString());
final completed = json.where((t) => t['isCompleted'] == true).length;
print('Complétées: $completed');
```

### Compter par priorité
```dart
final haut = json.where((t) => t['priority'] == 'haut').length;
final moyen = json.where((t) => t['priority'] == 'moyen').length;
final faible = json.where((t) => t['priority'] == 'faible').length;
print('Haut: $haut, Moyen: $moyen, Faible: $faible');
```

### Calculer la durée moyenne d'une tâche
```dart
final completed = json.where((t) => t['isCompleted'] == true);
for (var t in completed) {
  final created = DateTime.parse(t['createdAt']);
  final done = DateTime.parse(t['completedAt']);
  final duration = done.difference(created);
  print('${t['title']}: ${duration.inHours} heures');
}
```

---

## Backup et restauration

### Créer une sauvegarde
```bash
# Copier le fichier avec date
copy tasks.json tasks_backup_2024-08-16.json
```

### Restaurer une sauvegarde
```bash
# Copier la sauvegarde par-dessus l'actuelle
copy tasks_backup_2024-08-16.json tasks.json
```

### Automatiser avec script Dart
```dart
import 'dart:io';

void backupTasks() {
  final now = DateTime.now();
  final backup = 'tasks_backup_${now.toString().split(' ')[0]}.json';
  File('tasks.json').copySync(backup);
  print('Sauvegarde créée: $backup');
}

void main() {
  backupTasks();
}
```

---

## Exporter en formats autres

### Exporter en CSV
```dart
// tasks.json → CSV
void exportToCSV() {
  final json = jsonDecode(File('tasks.json').readAsStringSync());
  final csv = 'ID,Title,Priority,Completed\n';
  for (var task in json) {
    csv += '${task['id']},${task['title']},${task['priority']},${task['isCompleted']}\n';
  }
  File('tasks.csv').writeAsStringSync(csv);
}
```

### Exporter en texte lisible
```dart
void exportToText() {
  final json = jsonDecode(File('tasks.json').readAsStringSync());
  var text = '=== LISTE DES TÂCHES ===\n\n';
  for (var task in json) {
    final status = task['isCompleted'] ? '[✓]' : '[○]';
    text += '$status ${task['title']}\n';
    text += '   Description: ${task['description']}\n';
    text += '   Priorité: ${task['priority']}\n\n';
  }
  File('tasks.txt').writeAsStringSync(text);
}
```

---

Bon travail avec vos données! 📊

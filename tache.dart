import 'dart:io';
import 'dart:convert';

// Énumération des niveaux de priorité
enum Priority { faible, moyen, haut }

class Task {
  String id;
  String title;
  String description;
  Priority priority;
  bool isCompleted;
  DateTime createdAt;
  DateTime? completedAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    this.priority = Priority.moyen,
    this.isCompleted = false,
    required this.createdAt,
    this.completedAt,
  });

  // Convertir Task en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'priority': priority.toString().split('.').last,
      'isCompleted': isCompleted,
      'createdAt': createdAt.toIso8601String(),
      'completedAt': completedAt?.toIso8601String(),
    };
  }

  // Créer Task depuis JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      priority: _priorityFromString(json['priority'] ?? 'moyen'),
      isCompleted: json['isCompleted'],
      createdAt: DateTime.parse(json['createdAt']),
      completedAt: json['completedAt'] != null 
          ? DateTime.parse(json['completedAt']) 
          : null,
    );
  }

  // Convertir string en Priority
  static Priority _priorityFromString(String value) {
    switch (value) {
      case 'faible':
        return Priority.faible;
      case 'haut':
        return Priority.haut;
      default:
        return Priority.moyen;
    }
  }

  // Obtenir le symbole de priorité
  String getPrioritySymbol() {
    switch (priority) {
      case Priority.faible:
        return '📗';
      case Priority.moyen:
        return '📙';
      case Priority.haut:
        return '📕';
    }
  }

  // Obtenir le texte de priorité
  String getPriorityText() {
    switch (priority) {
      case Priority.faible:
        return 'Faible';
      case Priority.moyen:
        return 'Moyen';
      case Priority.haut:
        return 'Haut';
    }
  }

  @override
  String toString() {
    final status = isCompleted ? '✓' : '○';
    return '[$status] ${getPrioritySymbol()} $title (${getPriorityText()})\n    Description: $description\n    Créée: ${createdAt.toLocal().toString().split('.')[0]}';
  }
}

/// Classe TaskManager: Gère toutes les opérations sur les tâches
/// Cette classe est responsable de:
/// - Charger les tâches depuis le fichier JSON
/// - Sauvegarder les tâches dans le fichier JSON
/// - Ajouter, modifier, supprimer des tâches
/// - Afficher et filtrer les tâches
class TaskManager {
  /// Déclare une variable 'late' qui sera initialisée plus tard
  /// 'late' signifie que la variable sera assignée avant d'être utilisée
  late File tasksFile;
  
  /// Liste qui stocke toutes les tâches en mémoire pendant l'exécution
  List<Task> tasks = [];

  /// Constructeur de TaskManager
  /// S'exécute automatiquement quand on crée une instance: TaskManager()
  TaskManager() {
    // Récupère le répertoire courant (où le programme s'exécute)
    // Par exemple: C:\Users\AMADOU OURY\Desktop\mon projet en dart
    final directory = Directory.current.path;
    
    // Crée un objet File qui pointe vers 'tasks.json' dans ce répertoire
    // Le fichier n'est pas créé tout de suite, juste une référence à son chemin
    // Format du chemin: C:\Users\AMADOU OURY\Desktop\mon projet en dart\tasks.json
    tasksFile = File('$directory/tasks.json');
  }

  /// Méthode ASYNC pour charger les tâches depuis le fichier JSON
  /// ASYNC signifie que cette méthode prend du temps (I/O file - opération disque)
  /// FUTURE<VOID> signifie: "Cette fonction retournera rien, mais plus tard"
  /// 
  /// EXPLICATION POUR UN APPRENANT:
  /// 1. On vérifie si le fichier tasks.json existe
  /// 2. Si oui, on le lit et on convertit le JSON en objets Task
  /// 3. Si non, on crée une liste vide
  /// 4. Si une erreur se produit, on affiche le message d'erreur
  Future<void> loadTasks() async {
    // TRY-CATCH: Attrape les erreurs potentielles
    // Si le fichier n'existe pas ou est corrompu, on n'arrête pas le programme
    try {
      // AWAIT: Attend que le fichier soit lu (opération asynchrone)
      // tasksFile.exists() retourne true/false
      if (await tasksFile.exists()) {
        // Le fichier existe, on le lit
        // readAsString(): Lit tout le contenu du fichier comme une chaîne de caractères
        final content = await tasksFile.readAsString();
        
        // jsonDecode(): Convertit la chaîne JSON en objet Dart
        // Exemple entrée: '{"id":"123", "title":"Etudier"}'
        // Exemple sortie: Map<String, dynamic> ou List<dynamic>
        final List<dynamic> jsonData = jsonDecode(content);
        
        // .map(): Transforme chaque élément de la liste
        // (item) => Task.fromJson(item): Crée un objet Task à partir du JSON
        // .toList(): Convertit le résultat en Liste Dart
        // RÉSUMÉ: Convertit [JSON, JSON, JSON] vers [Task, Task, Task]
        tasks = jsonData.map((item) => Task.fromJson(item)).toList();
        
        // Affiche un message de succès avec le nombre de tâches chargées
        print('✓ ${tasks.length} tâche(s) chargée(s)');
      } else {
        // Le fichier n'existe pas encore
        // On crée une liste vide
        tasks = [];
        print('✓ Nouveau fichier de tâches créé');
      }
    } catch (e) {
      // CATCH: Attrape toute erreur qui s'est produite
      // 'e' est l'objet erreur avec les détails du problème
      print('Erreur lors du chargement: $e');
      tasks = [];
    }
  }

  /// Méthode ASYNC pour sauvegarder les tâches dans le fichier JSON
  /// Cette méthode est appelée chaque fois qu'on ajoute, modifie ou supprime une tâche
  /// PERSISTANCE: Les données restent même après la fermeture du programme
  ///
  /// EXPLICATION POUR UN APPRENANT:
  /// La sauvegarde se fait en 2 étapes:
  /// Étape 1: Convertir les objets Task en JSON (sérialisation)
  /// Étape 2: Écrire la chaîne JSON dans le fichier tasks.json
  /// 
  /// SANS CETTE MÉTHODE: Les tâches disparaissent à la fermeture!
  /// AVEC CETTE MÉTHODE: Les tâches persistent à chaque redémarrage!
  Future<void> saveTasks() async {
    try {
      // ÉTAPE 1: Convertir chaque Task en JSON
      // tasks.map((task) => task.toJson()): Appelle toJson() sur chaque tâche
      // Résultat: Une liste de Maps (dictionnaires JSON)
      // 
      // Exemple de Task.toJson():
      // {
      //   "id": "1692374518423",
      //   "title": "Etudier Dart",
      //   "description": "Apprendre async/await",
      //   "priority": "moyen",
      //   "isCompleted": false,
      //   "createdAt": "2024-08-16T14:35:18.423Z",
      //   "completedAt": null
      // }
      final jsonData = tasks.map((task) => task.toJson()).toList();
      
      // ÉTAPE 2: Convertir la liste en chaîne JSON et écrire dans le fichier
      // jsonEncode([Task1, Task2]): Crée une chaîne JSON valide
      // Format final (exemple avec 2 tâches):
      // [
      //   {"id":"123", "title":"Tache 1", "priority":"haut", ...},
      //   {"id":"124", "title":"Tache 2", "priority":"moyen", ...}
      // ]
      // 
      // writeAsString(): Écrit cette chaîne dans le fichier
      // - Si le fichier n'existe pas: il est créé
      // - Si le fichier existe: il est remplacé
      // - await: On attend que l'écriture soit complète
      await tasksFile.writeAsString(jsonEncode(jsonData));
      
      print('✓ Tâches sauvegardées');
    } catch (e) {
      // Si une erreur survient (pas de permission disque, etc.)
      print('✗ Erreur lors de la sauvegarde: $e');
    }
  }

  // Ajouter une tâche
  Future<void> addTask(String title, String description, Priority priority) async {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final task = Task(
      id: id,
      title: title,
      description: description,
      priority: priority,
      createdAt: DateTime.now(),
    );
    tasks.add(task);
    await saveTasks();
    print('✓ Tâche ajoutée: "$title" (Priorité: ${task.getPriorityText()})');
  }

  // Afficher toutes les tâches triées par priorité
  void displayTasks() {
    if (tasks.isEmpty) {
      print('\n📭 Aucune tâche. Commencez par en ajouter une!');
      return;
    }
    // Trier les tâches par priorité (Haut > Moyen > Faible)
    final sortedTasks = List<Task>.from(tasks);
    sortedTasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    
    print('\n╔════════════════════════════════════════╗');
    print('║    📋 LISTE DES TÂCHES (par priorité)  ║');
    print('╚════════════════════════════════════════╝\n');
    
    for (int i = 0; i < sortedTasks.length; i++) {
      print('${i + 1}. ${sortedTasks[i]}');
      print('---');
    }
  }

  // Afficher les tâches incomplètes (triées par priorité)
  void displayPendingTasks() {
    var pendingTasks = tasks.where((task) => !task.isCompleted).toList();
    if (pendingTasks.isEmpty) {
      print('\n✓ Aucune tâche en attente!');
      return;
    }
    // Trier par priorité
    pendingTasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    
    print('\n╔════════════════════════════════════════╗');
    print('║     ⏳ TÂCHES EN ATTENTE (par priorité)  ║');
    print('╚════════════════════════════════════════╝\n');
    
    for (int i = 0; i < pendingTasks.length; i++) {
      print('${i + 1}. ${pendingTasks[i]}');
      print('---');
    }
  }

  // Afficher les tâches completées (triées par priorité)
  void displayCompletedTasks() {
    var completedTasks = tasks.where((task) => task.isCompleted).toList();
    if (completedTasks.isEmpty) {
      print('\n📭 Aucune tâche completée.');
      return;
    }
    // Trier par priorité
    completedTasks.sort((a, b) => b.priority.index.compareTo(a.priority.index));
    
    print('\n╔════════════════════════════════════════╗');
    print('║        ✓ TÂCHES COMPLETÉES (par priorité) ║');
    print('╚════════════════════════════════════════╝\n');
    
    for (int i = 0; i < completedTasks.length; i++) {
      print('${i + 1}. ${completedTasks[i]}');
      print('---');
    }
  }

  /// Méthode ASYNC pour marquer une tâche comme complétée
  /// Paramètre: index = la position de la tâche dans la liste (0, 1, 2, etc.)
  /// 
  /// IMPORTANT POUR UN APPRENANT: Les indices commencent à 0!
  ///   Index 0 = 1ère tâche
  ///   Index 1 = 2ème tâche  
  ///   Index 2 = 3ème tâche
  ///   etc.
  ///
  /// CE QUE FAIT CETTE MÉTHODE:
  /// 1. Vérifie que l'index est valide
  /// 2. Change isCompleted à true
  /// 3. Enregistre l'heure de complétion
  /// 4. Sauvegarde dans le fichier JSON (PERSISTANCE!)
  Future<void> completeTask(int index) async {
    // VALIDATION: Vérifier que l'index est valide
    // index < 0: Négatif? (exemple: -1 est invalide, n'existe pas)
    // index >= tasks.length: Hors limites? 
    //   - Si 3 tâches (indices 0, 1, 2), alors index 3+ est invalide
    // L'opérateur || signifie "OU" (logique booléenne)
    //   Exemple: (true || false) = true
    if (index < 0 || index >= tasks.length) {
      print('✗ Tâche non trouvée');
      // RETURN: Arrête la fonction sans rien faire
      // Nous ne continuons pas le code après cette ligne
      return;
    }
    
    // L'index est valide, on peut continuer
    // tasks[index] accède à la tâche à la position 'index'
    // .isCompleted = true: Change le statut à "complété"
    tasks[index].isCompleted = true;
    
    // completedAt = DateTime.now(): Enregistre l'heure actuelle
    // DateTime.now() retourne: 2024-08-16 14:35:18.423 (heure système)
    // Cela permet de savoir QUAND la tâche a été complétée
    // Utile pour les statistiques: "J'ai complété 3 tâches aujourd'hui"
    tasks[index].completedAt = DateTime.now();
    
    // ÉTAPE CRITIQUE: Sauvegarder les modifications dans le fichier JSON
    // SANS saveTasks():
    //   - Les données changent seulement en mémoire
    //   - À la fermeture du programme, les changements sont perdus!
    //   - Au redémarrage, la tâche sera marquée incomplètée à nouveau!
    // AVEC saveTasks():
    //   - Les changements sont écrits dans tasks.json
    //   - Les données persisten au redémarrage
    // await: Attendre que la sauvegarde soit complète avant de continuer
    await saveTasks();
    
    // Afficher un message de confirmation à l'utilisateur
    print('✓ Tâche marquée comme complétée: "${tasks[index].title}"');
  }

  /// Méthode ASYNC pour supprimer une tâche de la liste
  /// Paramètre: index = la position de la tâche à supprimer
  ///
  /// CE QUE FAIT CETTE MÉTHODE:
  /// 1. Vérifie que l'index est valide
  /// 2. Sauvegarde le titre (avant suppression!)
  /// 3. Supprime la tâche de la liste
  /// 4. Sauvegarde dans le fichier JSON
  /// 5. Affiche un message de confirmation
  /// 
  /// ATTENTION: La suppression est définitive!
  /// - Vous ne pouvez pas l'annuler avec Ctrl+Z
  /// - Une fois saveTasks() appelée, c'est permanent!
  Future<void> deleteTask(int index) async {
    // VALIDATION: Vérifier que l'index existe
    // Même logique que dans completeTask
    if (index < 0 || index >= tasks.length) {
      print('✗ Tâche non trouvée');
      return;
    }
    
    // SAUVEGARDE DU TITRE: Avant de supprimer, on sauvegarde le titre
    // Pourquoi faire cela?
    // Parce qu'après removeAt(index), on ne peut plus accéder à cette tâche!
    // L'objet Task à cet index sera supprimé complètement
    // Si on ne sauvegarde pas le titre maintenant, on ne pourra pas l'afficher
    // 
    // final: Mot-clé qui crée une constante
    // Valeur ne peut pas changer après assignation
    // Utile pour éviter les modifications accidentelles
    final title = tasks[index].title;
    
    // removeAt(index): Supprime l'élément à la position 'index' de la liste
    // EXEMPLE:
    // Liste avant: ["Tâche1", "Tâche2", "Tâche3"]
    //              [Index 0] [Index 1] [Index 2]
    // Appel: removeAt(1)
    // Liste après: ["Tâche1", "Tâche3"]
    //              [Index 0] [Index 1]
    // 
    // La tâche à l'index 1 (Tâche2) est complètement supprimée
    // ATTENTION: Les indices se réajustent!
    // Tâche3 était à l'index 2, elle est maintenant à l'index 1
    tasks.removeAt(index);
    
    // ÉTAPE CRITIQUE: Sauvegarder les modifications dans le fichier JSON
    // SANS saveTasks():
    //   - La tâche sera supprimée de la mémoire (List<Task>)
    //   - Mais elle reste dans le fichier tasks.json!
    //   - Au redémarrage du programme, la tâche réapparaîtra!
    // AVEC saveTasks():
    //   - La tâche est supprimée du fichier tasks.json
    //   - Elle ne réapparaîtra plus jamais
    //   - C'est définitif et permanent!
    // await: Attendre que le fichier soit écrit avant de continuer
    await saveTasks();
    
    // Afficher un message de confirmation avec le titre qu'on a sauvegardé plus tôt
    print('✓ Tâche supprimée: "$title"');
  }

  /// Méthode ASYNC pour éditer (modifier) une tâche existante
  /// Paramètres:
  ///   - index: position de la tâche à modifier
  ///   - newTitle: nouveau titre (peut être null = "ne pas modifier")
  ///   - newDescription: nouvelle description (peut être null)
  /// 
  /// Les ? après String signifient "nullable" (peut être null)
  /// Nullable = la valeur peut être null ou une chaîne valide
  /// 
  /// CE QUE FAIT CETTE MÉTHODE:
  /// 1. Vérifie que l'index est valide
  /// 2. Modifie le titre SEULEMENT si newTitle n'est pas null
  /// 3. Modifie la description SEULEMENT si newDescription n'est pas null
  /// 4. Sauvegarde les modifications dans le fichier JSON
  Future<void> editTask(int index, String? newTitle, String? newDescription) async {
    // VALIDATION: Vérifier que l'index existe
    if (index < 0 || index >= tasks.length) {
      print('✗ Tâche non trouvée');
      return;
    }
    
    // MODIFICATION CONDITIONNELLE DU TITRE
    // if (newTitle != null): Vérifier que une nouvelle valeur a été fournie
    // Pourquoi? Parce que l'utilisateur ne veut peut-être modifier QUE la description
    // Il ne veut pas toucher au titre
    // 
    // Exemple d'utilisation:
    //   editTask(0, "Nouveau titre", null)  → Modifie SEULEMENT le titre
    //   editTask(0, null, "Nouvelle desc")  → Modifie SEULEMENT la description
    //   editTask(0, "Titre", "Description") → Modifie TOUT
    // 
    // tasks[index].title = newTitle: Remplacer l'ancien titre par le nouveau
    if (newTitle != null) tasks[index].title = newTitle;
    
    // MODIFICATION CONDITIONNELLE DE LA DESCRIPTION
    // Même logique que le titre
    if (newDescription != null) tasks[index].description = newDescription;
    
    // ÉTAPE CRITIQUE: Sauvegarder les modifications dans le fichier JSON
    // SANS saveTasks():
    //   - Les changements sont visibles en mémoire (pendant cette session)
    //   - Mais ils ne sont pas écrits dans le fichier
    //   - Au redémarrage, les modifications sont perdues!
    // AVEC saveTasks():
    //   - Les changements sont écrits dans tasks.json
    //   - Les modifications persisten au redémarrage
    // await: Attendre que le fichier soit écrit complètement
    await saveTasks();
    
    // Message de confirmation
    print('✓ Tâche modifiée');
  }

  // Chercher des tâches
  void searchTasks(String keyword) {
    final results = tasks.where((task) =>
        task.title.toLowerCase().contains(keyword.toLowerCase()) ||
        task.description.toLowerCase().contains(keyword.toLowerCase())
    ).toList();

    if (results.isEmpty) {
      print('\n✗ Aucune tâche trouvée pour: "$keyword"');
      return;
    }

    print('\n╔════════════════════════════════════════╗');
    print('║      🔍 RÉSULTATS DE RECHERCHE       ║');
    print('╚════════════════════════════════════════╝\n');
    
    for (int i = 0; i < results.length; i++) {
      print('${i + 1}. ${results[i]}');
      print('---');
    }
  }

  // Statistiques
  void displayStats() {
    final completed = tasks.where((task) => task.isCompleted).length;
    final pending = tasks.where((task) => !task.isCompleted).length;
    final total = tasks.length;
    final percentage = total > 0 ? ((completed / total) * 100).toStringAsFixed(1) : 0;

    print('\n╔════════════════════════════════════════╗');
    print('║          📊 STATISTIQUES              ║');
    print('╠════════════════════════════════════════╣');
    print('║ Total de tâches:     $total');
    print('║ Tâches complétées:   $completed');
    print('║ Tâches en attente:   $pending');
    print('║ Progression:         $percentage%');
    print('╚════════════════════════════════════════╝');
  }
}

// Menu principal
void showMenu() {
  print('\n╔════════════════════════════════════════╗');
  print('║   📋 GESTIONNAIRE DE TÂCHES EN CLI    ║');
  print('╠════════════════════════════════════════╣');
  print('║ 1. Ajouter une tâche (avec priorité)   ║');
  print('║ 2. Afficher toutes les tâches          ║');
  print('║ 3. Afficher les tâches en attente      ║');
  print('║ 4. Afficher les tâches complétées      ║');
  print('║ 5. Marquer une tâche comme complétée  ║');
  print('║ 6. Supprimer une tâche                 ║');
  print('║ 7. Éditer une tâche                    ║');
  print('║ 8. Chercher une tâche                  ║');
  print('║ 9. Afficher les statistiques           ║');
  print('║ 0. Quitter                             ║');
  print('╚════════════════════════════════════════╝');
}

Future<void> main() async {
  final manager = TaskManager();
  await manager.loadTasks();

  print('\n╔════════════════════════════════════════╗');
  print('║  Bienvenue dans le gestionnaire de tâches ║');
  print('╚════════════════════════════════════════╝');

  bool running = true;
  while (running) {
    showMenu();
    stdout.write('\n👉 Entrez votre choix: ');
    final choice = stdin.readLineSync() ?? '';

    switch (choice) {
      case '1':
        stdout.write('Titre de la tâche: ');
        final title = stdin.readLineSync() ?? '';
        if (title.isEmpty) {
          print('✗ Le titre ne peut pas être vide');
          break;
        }
        stdout.write('Description: ');
        final description = stdin.readLineSync() ?? '';
        
        // Demander la priorité
        print('\nPriorité:');
        print('  1 - Faible');
        print('  2 - Moyen');
        print('  3 - Haut');
        stdout.write('Choisissez la priorité (1-3) [2]: ');
        final priorityInput = stdin.readLineSync() ?? '2';
        Priority priority = Priority.moyen;
        switch (priorityInput) {
          case '1':
            priority = Priority.faible;
            break;
          case '3':
            priority = Priority.haut;
            break;
          default:
            priority = Priority.moyen;
        }
        
        await manager.addTask(title, description, priority);
        break;

      case '2':
        manager.displayTasks();
        break;

      case '3':
        manager.displayPendingTasks();
        break;

      case '4':
        manager.displayCompletedTasks();
        break;

      case '5':
        manager.displayTasks();
        stdout.write('\nNuméro de la tâche à marquer complétée: ');
        final indexStr = stdin.readLineSync() ?? '';
        try {
          final index = int.parse(indexStr) - 1;
          await manager.completeTask(index);
        } catch (e) {
          print('✗ Entrée invalide');
        }
        break;

      case '6':
        manager.displayTasks();
        stdout.write('\nNuméro de la tâche à supprimer: ');
        final indexStr = stdin.readLineSync() ?? '';
        try {
          final index = int.parse(indexStr) - 1;
          await manager.deleteTask(index);
        } catch (e) {
          print('✗ Entrée invalide');
        }
        break;

      case '7':
        manager.displayTasks();
        stdout.write('\nNuméro de la tâche à éditer: ');
        final indexStr = stdin.readLineSync() ?? '';
        try {
          final index = int.parse(indexStr) - 1;
          if (index < 0 || index >= manager.tasks.length) {
            print('✗ Tâche non trouvée');
            break;
          }
          stdout.write('Nouveau titre (appuyez sur Entrée pour garder le même): ');
          final newTitle = stdin.readLineSync();
          stdout.write('Nouvelle description (appuyez sur Entrée pour garder la même): ');
          final newDescription = stdin.readLineSync();
          await manager.editTask(
            index,
            newTitle?.isEmpty ?? true ? null : newTitle,
            newDescription?.isEmpty ?? true ? null : newDescription,
          );
        } catch (e) {
          print('✗ Erreur: $e');
        }
        break;

      case '8':
        stdout.write('Entrez le mot-clé à chercher: ');
        final keyword = stdin.readLineSync() ?? '';
        if (keyword.isEmpty) {
          print('✗ Le mot-clé ne peut pas être vide');
          break;
        }
        manager.searchTasks(keyword);
        break;

      case '9':
        manager.displayStats();
        break;

      case '0':
        print('\n👋 Au revoir!');
        running = false;
        break;

      default:
        print('✗ Choix invalide. Veuillez réessayer.');
    }
  }
}

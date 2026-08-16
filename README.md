# 📋 Gestionnaire de Tâches CLI en Dart

Une application moderne de gestion des tâches en ligne de commande, développée en Dart pur (sans Flutter).

## 🎯 Fonctionnalités

✅ **Ajouter des tâches** - Créez des tâches avec titre et description
✅ **Lister les tâches** - Affichage de toutes les tâches
✅ **Filtrer les tâches** - Voir seulement les tâches en attente ou complétées
✅ **Marquer comme complétée** - Validez vos tâches terminées
✅ **Éditer les tâches** - Modifiez titre et description
✅ **Supprimer les tâches** - Nettoyez votre liste
✅ **Chercher** - Trouvez rapidement une tâche par mot-clé
✅ **Statistiques** - Visualisez votre progression
✅ **Persistance des données** - Les tâches sont sauvegardées dans un fichier JSON

## 🚀 Installation & Exécution

### Prérequis
- **Dart SDK** (version 2.19 ou supérieure)
  - Téléchargez depuis [dart.dev](https://dart.dev/get-dart)

### 1. Installer les dépendances
```bash
cd "mon projet en dart"
dart pub get
```

### 2. Lancer l'application
```bash
dart run tache.dart
```

## 📖 Guide d'utilisation

### Menu Principal
```
1. Ajouter une tâche
2. Afficher toutes les tâches
3. Afficher les tâches en attente
4. Afficher les tâches complétées
5. Marquer une tâche comme complétée
6. Supprimer une tâche
7. Éditer une tâche
8. Chercher une tâche
9. Afficher les statistiques
0. Quitter
```

### Exemples d'utilisation

#### Ajouter une tâche
```
👉 Entrez votre choix: 1
Titre de la tâche: Finir le projet Dart
Description: Terminer l'application de gestion des tâches
✓ Tâche ajoutée: "Finir le projet Dart"
```

#### Afficher les tâches
```
👉 Entrez votre choix: 2

╔════════════════════════════════════════╗
║        📋 LISTE DES TÂCHES            ║
╚════════════════════════════════════════╝

1. [○] ID: 1692374518423 | Finir le projet Dart
    Description: Terminer l'application de gestion des tâches
    Créée: 2024-08-16 14:35:18
```

#### Marquer une tâche comme complétée
```
👉 Entrez votre choix: 5
Numéro de la tâche à marquer complétée: 1
✓ Tâche marquée comme complétée: "Finir le projet Dart"
```

#### Chercher une tâche
```
👉 Entrez votre choix: 8
Entrez le mot-clé à chercher: projet
```

## 📁 Structure du projet

```
mon projet en dart/
├── tache.dart          # Fichier principal de l'application
├── pubspec.yaml        # Configuration Dart
├── README.md           # Ce fichier
└── tasks.json          # Fichier de stockage des tâches (créé automatiquement)
```

## 💾 Sauvegarde des données

Les tâches sont automatiquement sauvegardées dans un fichier `tasks.json` dans le répertoire courant. 
Vous pouvez :
- **Exporter** : Copier le fichier `tasks.json` ailleurs
- **Importer** : Placer le fichier dans le même répertoire et relancer l'app
- **Partager** : Envoyer le fichier JSON à d'autres utilisateurs

## 🛠️ Architecture du code

### Classe `Task`
Représente une tâche avec :
- `id` : Identifiant unique basé sur le timestamp
- `title` : Titre de la tâche
- `description` : Description détaillée
- `isCompleted` : Statut de complétion
- `createdAt` : Date de création
- `completedAt` : Date de complétion (optionnel)

### Classe `TaskManager`
Gère toutes les opérations :
- Chargement/sauvegarde des tâches
- CRUD (Create, Read, Update, Delete)
- Filtrage et recherche
- Statistiques

## 📊 Statistiques

L'application fournit des statistiques en temps réel :
- Nombre total de tâches
- Tâches complétées
- Tâches en attente
- Pourcentage de progression

## 🎨 Interface utilisateur

L'application utilise :
- Des emojis pour une meilleure lisibilité
- Des boîtes ASCII pour les menus
- Un code de couleur visuel (✓ pour succès, ✗ pour erreurs)

## 🔧 Personnalisations possibles

Vous pouvez modifier facilement :
- Les catégories de tâches
- Les niveaux de priorité
- Les rappels/alertes
- L'export en CSV/PDF
- La synchro avec un serveur

## 📝 Licence

Projet libre d'utilisation et de modification.

## 💡 Conseils

- Sauvegardez régulièrement votre fichier `tasks.json`
- Utilisez des titres courts et clairs
- Complétez régulièrement vos tâches pour suivre votre progression
- Cherchez vos tâches pour retrouver rapidement ce que vous cherchez

Bon gestion des tâches! 🚀

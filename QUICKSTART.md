# 🚀 DÉMARRAGE RAPIDE

## Étape 1: Préparation
```bash
# Ouvrez un terminal
# Naviguez au dossier du projet
cd "C:\Users\AMADOU OURY\Desktop\mon projet en dart"

# Installez les dépendances
dart pub get
```

## Étape 2: Lancer l'application
```bash
dart run tache.dart
```

Vous verrez alors le menu principal de l'application.

## Étape 3: Première utilisation

### Ajouter une tâche
```
Entrez votre choix: 1
Titre de la tâche: Acheter du lait
Description: Aller au supermarché
✓ Tâche ajoutée: "Acheter du lait"
```

### Afficher toutes les tâches
```
Entrez votre choix: 2
```

### Marquer une tâche comme complétée
```
Entrez votre choix: 5
Numéro de la tâche à marquer complétée: 1
✓ Tâche marquée comme complétée: "Acheter du lait"
```

## 📋 Cas d'usage pratiques

### Workflow quotidien
1. Lancez l'app
2. Consultez les tâches en attente (option 3)
3. Complétez vos tâches (option 5)
4. Ajoutez de nouvelles tâches si besoin (option 1)
5. Quittez (option 0)

### Gestion de projet
1. Créez toutes les tâches du projet (option 1)
2. Consultez les statistiques (option 9)
3. Marquez les tâches terminées (option 5)
4. Suivez votre progression

### Recherche rapide
```
Entrez votre choix: 8
Entrez le mot-clé à chercher: reunion
```

## ⚙️ Commandes Dart utiles

```bash
# Formater le code
dart format tache.dart

# Vérifier la qualité du code
dart analyze

# Compiler en exécutable (optionnel)
dart compile exe tache.dart -o tache.exe

# Exécuter l'exécutable compilé
./tache.exe
```

## 🐛 Dépannage

### L'app ne démarre pas
- Vérifiez que Dart est installé: `dart --version`
- Installez les dépendances: `dart pub get`
- Vérifiez les permissions du fichier

### Le fichier tasks.json n'existe pas
- C'est normal! Il sera créé automatiquement à la première exécution

### Je ne vois pas les tâches
- Vérifiez que tasks.json est dans le même répertoire que tache.dart

## 💾 Sauvegarde et restauration

### Sauvegarder vos tâches
```bash
copy tasks.json tasks_backup.json
```

### Restaurer une sauvegarde
```bash
copy tasks_backup.json tasks.json
```

### Exporter au format JSON lisible
Le fichier tasks.json est déjà au format JSON et facilement lisible!

## 🎯 Prochaines étapes

Vous pouvez améliorer l'app en ajoutant:
- 📅 Dates d'échéance
- ⭐ Niveaux de priorité
- 🏷️ Catégories/Tags
- 🔔 Rappels
- 📊 Export PDF
- 🌐 Synchro cloud
- 🔐 Authentification utilisateur

Amusez-vous! 🎉

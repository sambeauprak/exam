# Examen technique

Installer un environnement Node.js complet et exécuter une application Express connectée à une base MySQL contenant la liste des étudiants.
L’utilisateur saisit son email @laplateforme.io et l’application affiche :
“Bravo NOM, t’as réussi !” avec des confettis.

## Consignes de l’épreuve

1. Installer les outils

Tous les installateurs sont déjà présents sur le Bureau :
• Git
• Node.js LTS
• Visual Studio Code

Installe chacun de ces outils.

Vérifications obligatoires dans PowerShell à présenter au bout de 15 minutes :

```shell
git --version
node -v
npm -v
```

2. Cloner le projet

Dans un dossier de travail :

```
git clone <URL_DU_REPO>
cd express-mysql-students
```

3. Installer les dépendances du projet

```
npm install
```

4. Configurer les variables d’environnement

Créer le fichier .env à partir du fichier .env.example

5. Initialiser la base de données MySQL

Si la DB n’est pas encore créée :

```bash
npm run seed
```

Ce script crée la base laplateforme_exam, la table students, et insère tous les étudiants.

6. Lancer l’application

```bash
npm start
```

Puis ouvrir : http://localhost:3000

Saisir un email @laplateforme.io.
• Si l’étudiant existe → félicitations + confettis
• Sinon → erreur “Étudiant non trouvé”

### structure du projet

```bash
express-mysql-students/
├─ server.js        → serveur express
├─ db.js            → connexion MySQL
├─ seed.js          → script d’initialisation DB
├─ sql/init.sql     → création DB + table + insert étudiants
├─ public/          → front HTML/CSS/JS
├─ .env.example
└─ package.json
```

Commandes utiles

```bash
npm install     # installe les dépendances
npm run seed    # crée et remplit la base de données
npm start       # lance l'application
```

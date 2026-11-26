# MiniTwit

Guide d'installation de l'application **MiniTwitter** et de sa base de données en environnement local (WampServer ou LAMPP/XAMPP).

---

## Prérequis

* Un serveur web local installé (**WampServer** ou **LAMPP**) incluant Apache, PHP et MySQL/MariaDB.
* **Git** installé sur la machine (ou la possibilité de télécharger l'archive du dépôt).
* Le fichier de script SQL `twitter.sql` fourni avec le projet.

---

## 1. Installation de l'application

* Ouvrez un terminal ou une invite de commandes et placez-vous dans le dossier racine web (`htdocs` pour LAMPP/XAMPP, ou le dossier web de votre environnement WAMP).
* Clonez le dépôt Git de l'application **MiniTwitter** dans ce dossier.
* Ouvrez l'interface graphique de **WampServer** ou **LAMPP** et démarrez les services web (Apache / base de données).
* Ouvrez votre navigateur web et accédez à l'adresse locale :
  * `http://localhost/` ou `http://127.0.0.1/` (suivi du nom du dossier de l'application si nécessaire).

---

## 2. Mise en place de la base de données

* Depuis votre navigateur, accédez à **phpMyAdmin** en ajoutant `/phpmyadmin/` à votre adresse locale (ex. : `http://localhost/phpmyadmin/`).
* **(1) Créer la base de données `twitter` :**
  * Rendez-vous dans l'onglet **Nouvelle base de données** / **Bases de données** de phpMyAdmin.
  * Saisissez le nom `twitter` puis validez la création.

![Création de la base de données twitter](./images/creation-bdd.png)

* **(2) Importer le fichier `twitter.sql` :**
  * Sélectionnez la base de données `twitter` dans le menu latéral gauche.
  * Ouvrez l'onglet **Importer**, choisissez le fichier `twitter.sql` généré via l'exportation phpMyAdmin, puis lancez l'importation.

![Importation du fichier twitter.sql](./images/import-sql.png)

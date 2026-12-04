# SysDash

Tableau de bord en ligne de commande en Bash sous Linux / WSL2 pour consulter /proc, analyser les journaux /var/log, auditer les permissions et gerer les erreurs et signaux.

## Membres du groupe
- ABOUELOUAFA Mohamed Hamza
- MAJDI Amine
- MOHCINE Mohamed Amine


## Prerequis
- Linux ou WSL2 (Ubuntu)
- Shell bash
- Acces en lecture aux fichiers systeme (/proc, /var/log)

## Installation et execution
1. Cloner le depot :
   git clone https://github.com/medhamza-sudo/projet-sysdash.git
   cd projet-sysdash
2. Rendre le script executable :
   chmod +x code/sysdash.sh
3. Verifier la syntaxe et lancer :
   bash -n code/sysdash.sh
   ./code/sysdash.sh

## Utilisation
Menu interactif (SYSDASH MENU) :
- a : informations systeme via /proc
- b : analyse des journaux via /var/log (grep, sed, awk)
- c : audit des permissions
- d : quitter proprement

## Structure du depot
- code/sysdash.sh : script principal commente
- rapport.pdf : rapport technique
- README.md : presentation et execution
- demo.mp4 : video de demonstration et explication du code

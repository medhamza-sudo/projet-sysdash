#!/usr/bin/env bash
#projet-sysdash
#Auteurs : ABOUELOUAFA Mohamed Hamza    Majdi Amine    MOHCINE Mohamed Amine
           

error() {
	echo "Erreur" >&2; }
	trap 'echo "" >&2; echo "Signal INT/TERM" >&2; exit 1' INT TERM 
	
sysdash_help() {
echo "sysdash help:"
echo "Options :" 
echo " --help "
}
if [[ "${1:-}" == "--help" ]]; then 
sysdash_help
exit 0
fi
lecture_proc() {
echo ""
read -rp "Rafraichissement: " refresh
refresh="${refresh:-1}"
for (( i=1; i<=refresh; i++)); do
echo "" 
echo "---CPU---"
echo ""
cat /proc/loadavg
echo "---RAM---"
echo ""
grep -E "MemTotal|MemFree|MemAvailable" /proc/meminfo
echo "---Tri par mémoire---"
echo ""
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 10
if [[ "$i" -lt "$refresh" ]]; then
sleep 5
fi 
done
}
analyse_logs() {
  fichier="/var/log/syslog"

  echo ""
  echo "=== Analyse de logs ==="

  echo "--- Top 5 IP ---" 
  echo ""
  grep -oE '([0-9]{1,3}\.){3}[0-9]{1,3}' "$fichier" | sort | uniq -c | sort -nr | head -n 5

  echo "--- Erreurs et avertissements ---"
  echo ""
  grep -iE "error|warn| 404" "$fichier" | sed 's/  */ /g' | head -n 5

  echo "--- Echecs d'authentification et de connexion ---"
  echo ""
  grep -iE "failed|authentication failure|could not connect|401" "$fichier" | awk '{print "Alerte -> " $0}' | head -n 5  
}
audit_permissions() {
  echo ""
  echo "=== Audit des permissions et comptes ==="

  echo "--- Comptes utilisateurs ---"
  echo ""
  awk -F: '{print $1 ":" $3 ":" $6 ":" $7}' /etc/passwd | head -n 10

  echo "--- Permissions du script et du dossier courant ---"
  echo ""
  ls -ld . code/sysdash.sh 2>/dev/null

  echo "--- Fichiers SUID / SGID (echantillon) ---"
  echo ""
  find /usr/bin /bin -type f \( -perm -4000 -o -perm -2000 \) 2>/dev/null | head -n 10

  echo "--- Masque par defaut (umask) ---"
  echo ""
  umask
} 
while true; do 
echo "SYSDASH MENU"
echo "a) Lecture /proc"
echo "b) Analyse de logs (/var/log)"
echo "c) Audit permissions"
echo "d) Quitter"
read -rp "Select from [a,b,c,d]:" insert
case "$insert" in 
a) lecture_proc ;;
b) analyse_logs ;;
c) audit_permissions ;;
d) exit 0 ;;
*) error ;;
esac
done

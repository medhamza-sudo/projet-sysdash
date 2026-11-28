#!/usr/bin/env bash
#projet-sysdash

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
read -rp "Rafraichissement: " refresh
refresh="${refresh:-1}"
for (( i=1; i<=refresh; i++)); do
echo "-------------------"
echo "---CPU---"
cat /proc/loadavg
echo "---RAM---"
grep -E "MemTotal|MemFree|MemAvailable" /proc/meminfo
echo "---Tri par mémoire---"
ps -eo pid,comm,%cpu,%mem --sort=-%mem | head -n 10
if [[ "$i" -lt "$refresh" ]]; then
sleep 5
fi 
done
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

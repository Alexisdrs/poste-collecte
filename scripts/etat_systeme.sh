


if [ "$#" -lt 1 ] || [ -z "$1" ]; then
    echo "Erreur : veuillez spécifier un dossier de destination en argument." >&2 # Vérifie qu'un dossier de destination a bien été passé en argument
    echo "Usage : $0 <dossier_destination>" >&2
    exit 1
fi

dossier_dest="$1"


if [ ! -d "$dossier_dest" ] || [ ! -w "$dossier_dest" ]; then
    echo "Erreur : le dossier '$dossier_dest' n'existe pas ou n'est pas accessible en écriture." >&2 # Vérifie que le dossier existe et qu'il est accessible en écriture
    exit 1
fi

# Normalise le chemin du dossier et construit le nom du rapport horodaté
dossier_propre="${dossier_dest%/}"
horodatage="$(date +%Y%m%d_%H%M%S)"
chemin_rapport="${dossier_propre}/etat_${horodatage}.txt"


{ 

    echo "=== Identification ===" # Récupère les informations système et écrit le rapport complet
    echo "Nom d'hôte : $(hostname)"
    echo "Utilisateur : ${USER:-$(id -un)}"
    echo "Date : $(date '+%Y-%m-%d %H:%M:%S')"
    echo "Architecture : $(uname -m)"
    echo ""

    echo "=== Système ==="
    echo "Version du noyau : $(uname -r)"
    echo "Temps de fonctionnement : $(uptime -p 2>/dev/null || uptime)"
    echo ""

    echo "=== Ressources ==="
    echo "--- Espace disque ---"
    df -h "$dossier_propre"
    echo "--- Mémoire disponible ---"
    free -h
    echo ""

    echo "=== Réseau ==="
    adresses_ip="$(hostname -I 2>/dev/null | xargs)"
    if [ -z "$adresses_ip" ]; then
        adresses_ip="$(ip -o addr show 2>/dev/null | awk '{print $4}' | paste -sd ' ' -)"
    fi
    passerelle_ligne="$(ip route show default 2>/dev/null | head -n 1)"
    passerelle_ip="$(printf '%s\n' "$passerelle_ligne" | awk '{print $3}')"

    echo "Adresses IP : ${adresses_ip:-Aucune}"
    echo "Passerelle : ${passerelle_ligne:-Aucune}"
    echo "Serveurs DNS :"
    if command -v resolvectl >/dev/null 2>&1 && resolvectl status >/dev/null 2>&1; then
        resolvectl status 2>/dev/null | awk '/DNS Servers:/ {for (i=3; i<=NF; i++) print $i}'
    else
        awk '/^nameserver/ {print $2}' /etc/resolv.conf 2>/dev/null
    fi
    echo ""

    echo "=== Connectivité ==="
    if [ -n "$passerelle_ip" ] && ping -c 1 -W 2 "$passerelle_ip" >/dev/null 2>&1; then
        echo "Passerelle ($passerelle_ip) : OK"
    else
        echo "Passerelle (${passerelle_ip:-inconnue}) : ECHEC"
    fi

    if ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1; then  # Test d'accès Internet via une IP publique
        echo "Internet (1.1.1.1) : OK"
    else
        echo "Internet (1.1.1.1) : ECHEC"
    fi

    if getent hosts raspberrypi.org >/dev/null 2>&1; then # Test de résolution DNS
        echo "DNS (raspberrypi.org) : OK"
    else
        echo "DNS (raspberrypi.org) : ECHEC"
    fi
    echo ""

    echo "=== Processus (top 5 mémoire) ==="
    ps -eo pid,ppid,user,%mem,%cpu,comm --sort=-%mem | head -n 6
} > "$chemin_rapport"

if [ ! -f "$chemin_rapport" ]; then # Vérifie que le rapport a bien été écrit et affiche son chemin
    echo "Erreur : impossible de créer le fichier de rapport '$chemin_rapport'." >&2
    exit 1
fi

echo "$chemin_rapport"
exit 0

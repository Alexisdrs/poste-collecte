# poste-collecte
relève périodiquement l'état du système et du réseau et produit un rapport

poste-collecte/
├── README.md
├── .gitignore
├── scripts/
│   └── etat_systeme.sh
└── docs/
    ├── installation.md
    └── reseau.md

Clone le dépot avec la clef SSH "git@github.com:Alexisdrs/poste-collecte.git" 

=== Identification ===
Nom d'hôte : DESKTOP-FPKT4O5
Utilisateur : a4351
Date : 2026-12-02 09:44:47
Architecture : x86_64

=== Système ===
Version du noyau : 6.18.58.1-microsoft-standard-WSL2
Temps de fonctionnement : up 1 hour, 2 minutes

=== Ressources ===
--- Espace disque ---
Filesystem      Size  Used Avail Use% Mounted on
tmpfs           7.8G  8.0K  7.8G   1% /tmp
--- Mémoire disponible ---
               total        used        free      shared  buff/cache   available
Mem:            15Gi       633Mi        14Gi       4.2Mi       226Mi        14Gi
Swap:          4.0Gi          0B       4.0Gi

=== Réseau ===
Adresses IP : 172.31.32.237
Passerelle : default via 172.31.32.1 dev eth0 proto kernel onlink
Serveurs DNS :
10.255.255.254

=== Connectivité ===
Passerelle (172.31.32.1) : ECHEC
Internet (1.1.1.1) : OK
DNS (raspberrypi.org) : OK

=== Processus (top 5 mémoire) ===
    PID    PPID USER     %MEM %CPU COMMAND
    255       1 root      0.2  0.0 unattended-upgr
    114       1 root      0.1  0.0 networkd-dispat
     47       1 root      0.1  0.0 systemd-journal
      1       0 root      0.0  0.0 systemd
   2797       1 root      0.0  0.1 wsl-pro-service
Darras Alexis

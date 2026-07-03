# MPVR v1 – Multi-Path Vector Routing

Graine MTTV-flp. Petite avancée, grande intention.

**Idée** : remplacer l'élection d'un chef (Raft) par une circulation multi-chemins qui choisit les routes les moins chères et garde la mémoire énergétique.

**Résultats simulation 5 nœuds, 100 tours, panne au tour 50**
- Raft : 8.02 énergie moyenne
- MPVR v3 (chemins moins chers) : 3.50 → -56%
- MPVR v4 (mémoire + quorum poreux) : 2.81 → -64.9%

Graphiques : voir simulation_v1 à v4.

**Pourquoi c'est une graine**
- 30 lignes, pas de dépendance
- avantage mesurable immédiat
- copiable par humain ou agent

Licence MIT – faites-en ce que vous voulez.

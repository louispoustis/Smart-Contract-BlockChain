# Smart-Contract-BlockChain
Etudiant : Louis Poustis 
CYBER 3 , Groupe B

Smart Contract NFT System
📝 Description du projet

Ce projet implémente un système de NFTs médicaux et de vesting, permettant de gérer :
Les dossiers médicaux sous forme de NFTs
Les permissions et consentements des patients
La gestion de vesting pour des NFT spéciaux
Des tests automatisés pour assurer la fiabilité des contrats

Le projet est écrit en Solidity, avec des scripts de déploiement et des tests pour valider le fonctionnement des contrats.

📂 Structure des fichiers
1️⃣ Contrats principaux (*.sol)

Ces fichiers contiennent la logique principale du projet.

Fichier	Description
Counter.sol	Contrat simple de compteur, utilisé comme exemple ou utilitaire.
MedicalConsentWallet.sol	Contrat gérant les consentements des patients pour la gestion de leurs données médicales.
MedicalRecordNFT.sol	NFT représentant un dossier médical individuel. Chaque NFT contient les métadonnées liées aux patients.
MedicalRecordVault.sol	Contrat “vault” sécurisant le stockage et l’accès aux NFTs médicaux.
NFTVestingWallet.sol	Contrat de vesting pour les NFTs, permettant de libérer progressivement certains NFTs selon des conditions de temps ou événements.
2️⃣ Tests (*.t.sol)

Ces fichiers contiennent les tests unitaires pour valider les contrats.

Fichier	Description
Counter.t.sol	Test du contrat Counter.sol. Vérifie les fonctions de comptage.
MedicalConsent.t.sol	Test du contrat MedicalConsentWallet.sol. Vérifie que les consentements sont correctement gérés.
MedicalRecordVault.t.sol	Test du contrat MedicalRecordVault.sol. Vérifie l’accès sécurisé aux NFTs.
NFTVestingWallet.t.sol	Test du contrat NFTVestingWallet.sol. Vérifie le bon fonctionnement du vesting des NFTs.
3️⃣ Scripts de déploiement (Deploy*.s.sol)

Ces fichiers contiennent les scripts pour déployer les contrats sur une blockchain locale ou testnet.

Fichier	Description
Deploy.s.sol	Script général de déploiement pour tous les contrats principaux.
DeployMedicalNFT.s.sol	Script spécifique pour déployer le contrat MedicalRecordNFT.sol.
DeployNFTSystem.s.sol	Script pour déployer le système complet de gestion de NFTs médicaux et consentements.
DeployNFTVestingWallet.s.sol	Script pour déployer le contrat NFTVestingWallet.sol.
⚙️ Fonctionnement global

Création de NFTs médicaux

Les dossiers médicaux sont tokenisés avec MedicalRecordNFT.sol et stockés dans MedicalRecordVault.sol.

Gestion des consentements

MedicalConsentWallet.sol permet aux patients de donner ou retirer leurs consentements.

Vesting des NFTs

NFTVestingWallet.sol gère la libération progressive de certains NFTs selon un calendrier ou des conditions spécifiques.

Déploiement

Les scripts Deploy*.s.sol permettent de déployer automatiquement les contrats sur une blockchain de test (ou locale).

Tests automatisés

Les fichiers *.t.sol assurent que les fonctions clés des contrats fonctionnent correctement avant de déployer sur un réseau réel.

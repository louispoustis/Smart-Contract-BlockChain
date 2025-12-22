DApp Médicale : Consentement & Accès aux Données Médicales
Problème réel

Dans le monde médical :

Les patients possèdent leurs données

Les médecins / hôpitaux doivent y accéder

L’accès doit être :

limité dans le temps

révocable

traçable

transparent

Aujourd’hui, c’est souvent opaque, centralisé et peu contrôlé par le patient.

Concept du Smart Contract
MedicalDataConsentWallet

Un contrat qui permet à un patient de :

donner un accès temporaire à ses données médicales

à un professionnel de santé

avec une date de début, une durée

et un historique immuable des accès

Important :
Les données médicales ne sont PAS stockées on-chain
On stocke uniquement :
des hashs IPFS
des droits d’accès



Essayer de creer un token avec ducoup un nombre de token 
creer un token qu'on envoie à l'utilisateur qui apres l'envoie au smart contract et celui ci va le verifier  et  marche commme un credit ,
Systeme Comptale 

Ce projet implémente un coffre-fort de dossiers médicaux où les données ne sont jamais stockées on-chain, uniquement leurs hashes.
Les médecins autorisés peuvent ajouter des dossiers à des patients, et les patients peuvent consulter leurs propres entrées.






📦 Structure du projet
src/            → contrat principal
test/           → tests Foundry (.t.sol)
script/         → script de déploiement

🛠 Installation
forge build
forge test

🚀 Déploiement
forge script script/MedicalRecordVault.s.sol --broadcast


## Foundry
**Foundry is a blazing fast, portable and modular toolkit for Ethereum application development written in Rust.**

Foundry consists of:

- **Forge**: Ethereum testing framework (like Truffle, Hardhat and DappTools).
- **Cast**: Swiss army knife for interacting with EVM smart contracts, sending transactions and getting chain data.
- **Anvil**: Local Ethereum node, akin to Ganache, Hardhat Network.
- **Chisel**: Fast, utilitarian, and verbose solidity REPL.

## Documentation

https://book.getfoundry.sh/

## Usage

### Build

```shell
$ forge build
```

### Test

```shell
$ forge test
```

### Format

```shell
$ forge fmt
```

### Gas Snapshots

```shell
$ forge snapshot
```

### Anvil

```shell
$ anvil
```

### Deploy

```shell
$ forge script script/Counter.s.sol:CounterScript --rpc-url <your_rpc_url> --private-key <your_private_key>
```

### Cast

```shell
$ cast <subcommand>
```

### Help

```shell
$ forge --help
$ anvil --help
$ cast --help
```

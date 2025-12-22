// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/// @title MedicalRecordVault
/// @notice Stockage sécurisé de hashes de dossiers médicaux pour un patient.
/// @dev Les données médicales NE SONT PAS stockées, uniquement des hashes.

contract MedicalRecordVault {
    address public admin;

    // médecins autorisés
    mapping(address => bool) public isDoctor;

    // patient => liste de hashes de dossiers
    mapping(address => bytes32[]) private records;

    event DoctorAdded(address doctor);
    event DoctorRemoved(address doctor);
    event MedicalRecordAdded(address indexed patient, bytes32 recordHash);

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Not admin");
        _;
    }

    modifier onlyDoctor() {
        require(isDoctor[msg.sender], "Not a doctor");
        _;
    }

    function addDoctor(address doctor) external onlyAdmin {
        isDoctor[doctor] = true;
        emit DoctorAdded(doctor);
    }

    function removeDoctor(address doctor) external onlyAdmin {
        isDoctor[doctor] = false;
        emit DoctorRemoved(doctor);
    }

    function addMedicalRecord(address patient, bytes32 recordHash)
        external
        onlyDoctor
    {
        records[patient].push(recordHash);
        emit MedicalRecordAdded(patient, recordHash);
    }

    function getMyRecords() external view returns (bytes32[] memory) {
        return records[msg.sender];
    }
}

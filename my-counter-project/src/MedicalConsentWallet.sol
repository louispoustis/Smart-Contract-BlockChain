// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "./MedicalRecordNFT.sol";

contract MedicalConsentWallet is Ownable, ReentrancyGuard {

    struct AccessGrant {
        address medicalActor;
        uint256 startTime;
        uint256 duration;
        bool revoked;
    }

    MedicalRecordNFT public immutable medicalNFT;

    // tokenId => accès
    mapping(uint256 => AccessGrant[]) public accessGrants;

    event AccessGranted(
        uint256 indexed tokenId,
        address indexed medicalActor,
        uint256 startTime,
        uint256 duration
    );

    event AccessRevoked(
        uint256 indexed tokenId,
        address indexed medicalActor
    );

    constructor(address nftAddress) Ownable(msg.sender) {
        medicalNFT = MedicalRecordNFT(nftAddress);
    }

    /**
     * @dev Seul le propriétaire du NFT peut donner accès
     */
    function grantAccess(
        uint256 tokenId,
        address medicalActor,
        uint256 startTime,
        uint256 duration
    ) external {
        require(
            medicalNFT.ownerOf(tokenId) == msg.sender,
            "Not NFT owner"
        );
        require(duration > 0, "Invalid duration");

        accessGrants[tokenId].push(
            AccessGrant({
                medicalActor: medicalActor,
                startTime: startTime,
                duration: duration,
                revoked: false
            })
        );

        emit AccessGranted(tokenId, medicalActor, startTime, duration);
    }

    function revokeAccess(uint256 tokenId, uint256 index) external {
        require(
            medicalNFT.ownerOf(tokenId) == msg.sender,
            "Not NFT owner"
        );

        AccessGrant storage grant = accessGrants[tokenId][index];
        grant.revoked = true;

        emit AccessRevoked(tokenId, grant.medicalActor);
    }

    function hasAccess(
        uint256 tokenId,
        address medicalActor
    ) public view returns (bool) {
        AccessGrant[] memory grants = accessGrants[tokenId];

        for (uint256 i = 0; i < grants.length; i++) {
            AccessGrant memory g = grants[i];

            if (
                g.medicalActor == medicalActor &&
                !g.revoked &&
                block.timestamp >= g.startTime &&
                block.timestamp <= g.startTime + g.duration
            ) {
                return true;
            }
        }
        return false;
    }
}

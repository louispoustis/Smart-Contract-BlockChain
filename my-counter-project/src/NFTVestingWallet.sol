// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";

contract NFTVestingWallet is ReentrancyGuard {

    struct AccessSchedule {
        address beneficiary;   // docteur, laboratoire, etc.
        uint256 startTime;     // début de l'accès
        uint256 duration;      // durée de l'accès
        bool revoked;          // accès révoqué ou non
    }

    IERC721 public immutable nft;

    // tokenId => liste d'autorisations d'accès
    mapping(uint256 => AccessSchedule[]) public accessSchedules;

    constructor(address nftAddress) {
        nft = IERC721(nftAddress);
    }

    /**
     * @dev Seul le propriétaire du NFT (le patient) peut accorder un accès
     */
    function grantAccess(
        uint256 tokenId,
        address beneficiary,
        uint256 startTime,
        uint256 duration
    ) external nonReentrant {
        require(nft.ownerOf(tokenId) == msg.sender, "Not NFT owner");
        require(duration > 0, "Invalid duration");

        accessSchedules[tokenId].push(
            AccessSchedule({
                beneficiary: beneficiary,
                startTime: startTime,
                duration: duration,
                revoked: false
            })
        );
    }

    /**
     * @dev Seul le propriétaire du NFT peut révoquer un accès
     */
    function revokeAccess(uint256 tokenId, uint256 index) external nonReentrant {
        require(nft.ownerOf(tokenId) == msg.sender, "Not NFT owner");

        AccessSchedule storage sched = accessSchedules[tokenId][index];
        sched.revoked = true;
    }

    /**
     * @dev Vérifie si une adresse a actuellement accès au dossier
     */
    function hasAccess(
        uint256 tokenId,
        address beneficiary
    ) public view returns (bool) {
        AccessSchedule[] memory schedules = accessSchedules[tokenId];

        for (uint256 i = 0; i < schedules.length; i++) {
            AccessSchedule memory s = schedules[i];

            if (
                s.beneficiary == beneficiary &&
                !s.revoked &&
                block.timestamp >= s.startTime &&
                block.timestamp <= s.startTime + s.duration
            ) {
                return true;
            }
        }
        return false;
    }
}

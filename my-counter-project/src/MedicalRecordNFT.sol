// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract MedicalRecordNFT is ERC721, Ownable {

    uint256 private _tokenIdCounter;

    constructor() ERC721("Medical Record", "MEDREC") Ownable(msg.sender) {}

    /**
     * @dev Mint un dossier médical pour un patient
     * Chaque patient ne peut avoir qu’un seul NFT
     */
    function mint(address patient) external onlyOwner returns (uint256) {
        require(balanceOf(patient) == 0, "Patient already has a record");

        _tokenIdCounter++;
        uint256 tokenId = _tokenIdCounter;

        _safeMint(patient, tokenId);
        return tokenId;
    }

    /**
     * @dev Soulbound : empêche tout transfert
     */
    function _update(
        address to,
        uint256 tokenId,
        address auth
    ) internal override returns (address) {
        address from = _ownerOf(tokenId);
        if (from != address(0) && to != address(0)) {
            revert("Soulbound token");
        }

        return super._update(to, tokenId, auth);
    }
}

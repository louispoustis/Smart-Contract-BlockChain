// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MedicalRecordNFT.sol";
import "../src/MedicalConsentWallet.sol";

contract MedicalConsentTest is Test {

    MedicalRecordNFT nft;
    MedicalConsentWallet consent;

    address patient = address(0x1);
    address doctor = address(0x2);
    address hacker = address(0x3);

    uint256 tokenId;

    function setUp() public {
        // Déploiement des contrats
        nft = new MedicalRecordNFT();
        consent = new MedicalConsentWallet(address(nft));

        // Mint du NFT médical pour le patient
        vm.prank(nft.owner());
        tokenId = nft.mint(patient);
    }

    /*//////////////////////////////////////////////////////////////
                            ERC721
    //////////////////////////////////////////////////////////////*/

    function test_PatientOwnsNFT() public {
        assertEq(nft.ownerOf(tokenId), patient);
    }

    function test_CannotTransferSoulboundNFT() public {
        vm.prank(patient);
        vm.expectRevert("Soulbound token");
        nft.transferFrom(patient, doctor, tokenId);
    }

    /*//////////////////////////////////////////////////////////////
                        CONSENTEMENT
    //////////////////////////////////////////////////////////////*/

    function test_PatientCanGrantAccess() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            30 days
        );

        bool hasAccess = consent.hasAccess(tokenId, doctor);
        assertTrue(hasAccess);
    }

    function test_NonOwnerCannotGrantAccess() public {
        vm.prank(hacker);
        vm.expectRevert("Not NFT owner");
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            30 days
        );
    }

    function test_AccessDeniedBeforeStartTime() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp + 10 days,
            30 days
        );

        assertFalse(consent.hasAccess(tokenId, doctor));
    }

    function test_AccessGrantedDuringVestingPeriod() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            30 days
        );

        vm.warp(block.timestamp + 15 days);

        assertTrue(consent.hasAccess(tokenId, doctor));
    }

    function test_AccessDeniedAfterExpiration() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            10 days
        );

        vm.warp(block.timestamp + 11 days);

        assertFalse(consent.hasAccess(tokenId, doctor));
    }

    function test_PatientCanRevokeAccess() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            30 days
        );

        vm.prank(patient);
        consent.revokeAccess(tokenId, 0);

        assertFalse(consent.hasAccess(tokenId, doctor));
    }

    function test_NonOwnerCannotRevokeAccess() public {
        vm.prank(patient);
        consent.grantAccess(
            tokenId,
            doctor,
            block.timestamp,
            30 days
        );

        vm.prank(hacker);
        vm.expectRevert("Not NFT owner");
        consent.revokeAccess(tokenId, 0);
    }
}

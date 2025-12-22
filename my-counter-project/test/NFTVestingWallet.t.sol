// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/MedicalRecordNFT.sol";
import "../src/NFTVestingWallet.sol";

contract NFTVestingWalletTest is Test {
    MedicalRecordNFT nft;
    NFTVestingWallet vesting;

    address patient = address(0x1);
    address doctor = address(0x2);
    address hacker = address(0x3);

    uint256 tokenId;

    function setUp() public {
        // Déployer le NFT
        nft = new MedicalRecordNFT();

        // Mint pour le patient
        tokenId = nft.mint(patient);

        // Déployer le vesting wallet en liant le NFT
        vesting = new NFTVestingWallet(address(nft));
    }

    function test_PatientOwnsNFT() public {
        assertEq(nft.ownerOf(tokenId), patient);
    }

    function test_PatientCanGrantAccess() public {
        vm.prank(patient);
        vesting.grantAccess(tokenId, doctor, block.timestamp, 30 days);

        assertTrue(vesting.hasAccess(tokenId, doctor));
    }

    function test_NonOwnerCannotGrantAccess() public {
        vm.prank(hacker);
        vm.expectRevert("Not NFT owner");
        vesting.grantAccess(tokenId, doctor, block.timestamp, 30 days);
    }

    function test_AccessDeniedBeforeStart() public {
        vm.prank(patient);
        vesting.grantAccess(tokenId, doctor, block.timestamp + 1 days, 30 days);

        assertFalse(vesting.hasAccess(tokenId, doctor));
    }

    function test_AccessDuringPeriod() public {
        vm.prank(patient);
        vesting.grantAccess(tokenId, doctor, block.timestamp, 30 days);

        vm.warp(block.timestamp + 15 days);

        assertTrue(vesting.hasAccess(tokenId, doctor));
    }

    function test_AccessDeniedAfterExpiration() public {
        vm.prank(patient);
        vesting.grantAccess(tokenId, doctor, block.timestamp, 10 days);

        vm.warp(block.timestamp + 11 days);

        assertFalse(vesting.hasAccess(tokenId, doctor));
    }

    function test_PatientCanRevokeAccess() public {
        vm.prank(patient);
        vesting.grantAccess(tokenId, doctor, block.timestamp, 30 days);

        vm.prank(patient);
        vesting.revokeAccess(tokenId, 0);

        assertFalse(vesting.hasAccess(tokenId, doctor));
    }
}

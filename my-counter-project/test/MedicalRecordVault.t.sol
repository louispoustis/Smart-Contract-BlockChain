// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/MedicalRecordVault.sol";

contract MedicalRecordVaultTest is Test {
    MedicalRecordVault vault;

    address admin = address(this);
    address doctor = address(0x1);
    address patient = address(0x2);

    function setUp() public {
        vault = new MedicalRecordVault();
    }

    function testAdminIsDeployer() public {
        assertEq(vault.admin(), admin);
    }

    function testAddDoctor() public {
        vault.addDoctor(doctor);
        assertTrue(vault.isDoctor(doctor));
    }

    function testDoctorCanAddRecord() public {
        vault.addDoctor(doctor);

        // simule que l'appel vient du doctor
        vm.prank(doctor);
        vault.addMedicalRecord(patient, keccak256("dossier1"));

        // patient consulte ses dossier
        vm.prank(patient);
        bytes32[] memory rec = vault.getMyRecords();

        assertEq(rec.length, 1);
        assertEq(rec[0], keccak256("dossier1"));
    }

    function test_RevertIf_NonDoctorAddsRecord() public {
        vm.prank(address(0xBEEF));
        vm.expectRevert("Not a doctor");
        vault.addMedicalRecord(patient, keccak256("dossier1"));
    }

}

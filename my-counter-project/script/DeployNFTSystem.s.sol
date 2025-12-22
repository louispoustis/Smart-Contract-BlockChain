// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/MedicalRecordNFT.sol";
import "../src/NFTVestingWallet.sol";

contract DeployNFTSystem is Script {
    function run() external {
        vm.startBroadcast();

        MedicalRecordNFT nft = new MedicalRecordNFT();
        NFTVestingWallet wallet = new NFTVestingWallet(address(nft));

        vm.stopBroadcast();
    }
}

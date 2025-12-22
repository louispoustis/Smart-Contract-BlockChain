// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/NFTVestingWallet.sol";

contract DeployNFTVestingWallet is Script {
    function run(address nftAddress) external {
        vm.startBroadcast();

        NFTVestingWallet vesting = new NFTVestingWallet(nftAddress);

        vm.stopBroadcast();
    }
}


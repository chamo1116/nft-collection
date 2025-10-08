// SPDX-License-Identifier: UNLICENSED

pragma solidity 0.8.24;

import {Script} from "forge-std/Script.sol";
import {BANFTCollection} from "../src/BANFTCollection.sol";

contract DeployNFTCollection is Script {
    function run() external returns (BANFTCollection) {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        vm.startBroadcast(deployerPrivateKey);

        string memory name_ = "Landscapes NFT";
        string memory symbol_ = "LANDNFT";
        uint256 totalSupply_ = 2;
        string memory baseUri_ = "ipfs://bafybeiavoi4gqvtj6ixu55mh25gewtfbzxz4fuv45reuwklscg3nfzbwia/";
        BANFTCollection nftCollection = new BANFTCollection(name_, symbol_, totalSupply_, baseUri_);

        vm.stopBroadcast();
        return nftCollection;
    }
}

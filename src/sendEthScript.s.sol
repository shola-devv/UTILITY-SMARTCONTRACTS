// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/SendEth.sol";

/// @notice Example Foundry script that deploys and funds the SendEth contract, then calls sendNow()
contract SendEthScript is Script {
    function run() external {
        vm.startBroadcast(); // Uses your private key from env: PRIVATE_KEY

        // Deploy the contract
        SendEth sendEth = new SendEth();

        // Send some ETH to the contract first
        payable(address(sendEth)).transfer(0.02 ether);

        // Call the function that sends ETH to the hardcoded recipient
        sendEth.sendNow();

        vm.stopBroadcast();
    }

    // Allow sending ETH from script itself
    receive() external payable {}
}

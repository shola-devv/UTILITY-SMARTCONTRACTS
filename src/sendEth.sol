// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/// @title SendEth - Example contract that sends ETH to a fixed address when called, replace address payable public recipient with address, replace uint256 public constant AMOUNT with AMOUNT 
contract SendEth {
    address payable public recipient = payable(0xAbC1234567890123456789012345678901234567);
    uint256 public constant AMOUNT = 0.01 ether; // amount to send

    // Execute sending ETH from the contract’s own balance
    function sendNow() external {
        require(address(this).balance >= AMOUNT, "Insufficient contract balance");
        (bool success, ) = recipient.call{value: AMOUNT}("");
        require(success, "ETH transfer failed");
    }

    // Allow funding the contract
    receive() external payable {}
}

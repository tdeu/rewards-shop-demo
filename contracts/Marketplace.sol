// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

/// Customers pay in HBAR to unlock a reward pack.
contract Marketplace {
    uint256 public constant PRICE = 25 ether;
    address public immutable owner;

    error IncorrectPayment(uint256 expected, uint256 sent);

    constructor() { owner = msg.sender; }

    function buy() external payable {
        if (msg.value != PRICE) revert IncorrectPayment(PRICE, msg.value);
    }
}

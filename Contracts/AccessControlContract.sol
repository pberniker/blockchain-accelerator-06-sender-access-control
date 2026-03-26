// SPDX-License-Identifier: GPL-3.0-only

pragma solidity 0.8.24;

contract AccessControlContract {
    // Variables
    uint256 public fee = 10;
    address public adminAddress;

    // Construct
    constructor(address adminAddress_) {
        adminAddress = adminAddress_;
    }

    // Functions

    // Externals
    function setFee(uint256 fee_) external  {
        if (msg.sender != adminAddress) {
            revert();
        }

        fee = fee_;
    }
}
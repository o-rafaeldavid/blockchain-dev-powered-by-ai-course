// Get funds from users
// Withdraw funds
// Set a minimum funding value is USD

// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import { AggregatorV3Interface } from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    uint256 minUsd = 10;

    function fund() public payable {
        require(msg.value >= 1e18, "not enough ETH");

        // on revert: undo any actions that have been dun preveosly,
        // and send remaining gas back
    }

    function withdraw(uint256) public{
        
    }

    function getPrice() public {
        // Address: 0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419
    }
}
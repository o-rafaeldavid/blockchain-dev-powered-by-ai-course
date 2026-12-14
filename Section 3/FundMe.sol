// Get funds from users
// Withdraw funds
// Set a minimum funding value is USD

// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import { AggregatorV3Interface } from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    uint256 minUsd = 10;
    AggregatorV3Interface priceFeed;

    constructor() {
        priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    function fund() public payable {
        require(msg.value >= 1e18, "not enough ETH");

        // on revert: undo any actions that have been dun preveosly,
        // and send remaining gas back
    }

    function withdraw(uint256) public{
        
    }

    function getPrice() public view returns(int256) {
        (, int256 answer,,,) = priceFeed.latestRoundData();
        return answer;
    }
}
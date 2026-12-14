// Get funds from users
// Withdraw funds
// Set a minimum funding value is USD

// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {PriceConverter}from "./PriceConverter.sol";

contract FundMe {
    using PriceConverter for uint256;
    uint256 public minUsd = 1 * 1e16; // 1cent
    mapping(address => uint256) public addressToAmountFunded;

    function fund() public payable {
        require(msg.value.getConversionRate() >= minUsd, "not enough ETH");
        addressToAmountFunded[msg.sender] = addressToAmountFunded[msg.sender] + msg.value;

        // on revert: undo any actions that have been dun preveosly,
        // and send remaining gas back
    }

    function withdraw(uint256) public{
        
    }

    function getDeposited() public view returns(uint256) {
        return addressToAmountFunded[msg.sender];
    }
 

 
}
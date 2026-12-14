// Get funds from users
// Withdraw funds
// Set a minimum funding value is USD

// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import { AggregatorV3Interface } from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    uint256 public minUsd = 1 * 1e16; // 1cent
    AggregatorV3Interface priceFeed;
    mapping(address => uint256) public addressToAmountFunded;

    constructor() {
        priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    function fund() public payable {
        require(getConversionRate(msg.value) >= minUsd, "not enough ETH");
        addressToAmountFunded[msg.sender] = addressToAmountFunded[msg.sender] + msg.value;

        // on revert: undo any actions that have been dun preveosly,
        // and send remaining gas back
    }

    function withdraw(uint256) public{
        
    }

    function getDeposited() public view returns(uint256) {
        return addressToAmountFunded[msg.sender];
    }

    function getPrice() public view returns(uint256) {
        (, int256 answer,,,) = priceFeed.latestRoundData();
        return uint256(answer * 1e10);
    }

    function getConversionRate(uint256 ethAmount) public view returns(uint256){
        uint256 ethPrice = getPrice();
        uint256 ethAmountInUSD = (ethPrice * ethAmount) / 1e18;

        return ethAmountInUSD;
    }
}
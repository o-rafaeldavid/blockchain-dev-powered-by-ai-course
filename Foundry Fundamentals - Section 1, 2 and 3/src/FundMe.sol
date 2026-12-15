// Get funds from users
// Withdraw funds
// Set a minimum funding value is USD

// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {PriceConverter} from "./PriceConverter.sol";
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

error FundMe_NotOwner();

contract FundMe is PriceConverter {
    uint256 public constant MINIMUM_USD = 1 * 1e16; // 1cent
    address[] public funders;
    mapping(address => uint256) public addressToAmountFunded;

    address public immutable i_owner;

    constructor(address priceFeed) PriceConverter(priceFeed) {
        i_owner = msg.sender;
        s_priceFeed = AggregatorV3Interface(priceFeed);
    }

    function fund() public payable {
        require(getConversionRate(msg.value) >= MINIMUM_USD, "not enough ETH");
        addressToAmountFunded[msg.sender] =
            addressToAmountFunded[msg.sender] +
            msg.value;
        funders.push(msg.sender);

        // on revert: undo any actions that have been dun preveosly,
        // and send remaining gas back
    }

    function withdrawAll() public onlyOwner {
        for (
            uint256 funderIndex = 0;
            funderIndex < funders.length;
            funderIndex++
        ) {
            address funder = funders[funderIndex];
            addressToAmountFunded[funder] = 0;
        }

        funders = new address[](0);

        // transfer
        // ~2300 gas | on error: throws error
        // payable(msg.sender).transfer(address(this).balance);

        // send
        // ~2300 gas | returns bool
        // bool sendSuccess = payable(msg.sender).send(address(this).balance);
        // require(sendSuccess, "Send failed");

        // call
        // forward all gas or set gas | returns bool
        // can call any function inside the blockchain without requiring the ABI (string)
        // IS THE RECOMMENDED WAY
        (bool callSuccess /* bytes memory dataReturned */, ) = payable(
            msg.sender
        ).call{value: address(this).balance}("");
        require(callSuccess, "Call failed");
    }

    function getDeposited() public view returns (uint256) {
        return addressToAmountFunded[msg.sender];
    }

    function getVersion() public view returns (uint256) {
        return s_priceFeed.getVersion();
    }

    function setPriceFeed(address priceFeed) public onlyOwner {
        return s_priceFeed.setPriceFeed(priceFeed);
    }

    modifier onlyOwner() {
        // require(msg.sender == i_owner, "Must be owner!");

        // gas efficient
        if (msg.sender != i_owner) {
            revert FundMe_NotOwner();
        }
        _;
    }

    receive() external payable {
        fund();
    }

    fallback() external payable {
        fund();
    }
}

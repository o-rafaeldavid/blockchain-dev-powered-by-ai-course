// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";

contract FundMeTest is Test {
    FundMe public fundMe;

    function setUp() external {
        fundMe = new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    }

    function testMinDollar() public {
        assertEq(fundMe.MINIMUM_USD(), 1 * 1e16);
    }

    function testOwnerIsMsgSender() public {
        assertEq(fundMe.i_owner(), address(this));
    }

    function testPriceFeedVersion() public {
        // be aware that this test will fail if is not on Sepolia testnet,
        // since the price feed address is hardcoded in the contract
        // and if the price feed address changes in the future
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
}

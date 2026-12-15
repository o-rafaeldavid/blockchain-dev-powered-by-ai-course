// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test, console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {DeployFundMe} from "../script/DeployFundMe.s.sol";

contract FundMeTest is Test {
    FundMe public fundMe;

    function setUp() external {
        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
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

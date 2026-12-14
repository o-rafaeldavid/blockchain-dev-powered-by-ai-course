// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import { SimpleStorage } from "./SimpleStorage.sol";

contract AddFiveStorage is SimpleStorage {


    function setContractFavoriteNumber(uint256 _contractFavoriteNumber) public override {
        contractFavoriteNumber = _contractFavoriteNumber + 5;
    }
}
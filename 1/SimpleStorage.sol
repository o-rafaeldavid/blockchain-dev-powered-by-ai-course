// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

contract SimpleStorage {
    mapping(string => uint256) public nameToFavoriteNumber;

    
    function addPerson(string calldata _name, uint256 _favoriteNumber) public {
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract SimpleStorage {
    uint256 public contractFavoriteNumber;
    mapping(string => uint256) public nameToFavoriteNumber;
    mapping(string => bool) public exists;

    function addPerson(string calldata _name, uint256 _favoriteNumber) public {
        nameToFavoriteNumber[_name] = _favoriteNumber;
        exists[_name] = true;
    }

    function getFavoriteByName(
        string calldata _name
    ) public view returns (uint256) {
        require(exists[_name], "Person not found");
        return nameToFavoriteNumber[_name];
    }

    function getContractFavoriteNumber() public view returns (uint256) {
        return contractFavoriteNumber;
    }

    function setContractFavoriteNumber(
        uint256 _contractFavoriteNumber
    ) public virtual {
        contractFavoriteNumber = _contractFavoriteNumber;
    }
}

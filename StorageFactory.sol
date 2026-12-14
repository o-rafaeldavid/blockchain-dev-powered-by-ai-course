// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;
import { SimpleStorage } from "./SimpleStorage.sol";

contract StorageFactory {
    SimpleStorage[] public listSimpleStorage;

    function createSimpleStorageContract() public {
        listSimpleStorage.push(new SimpleStorage());
    }

    function sfStore(
        uint256 _simpleStorageIndex,
        uint256 _newSimpleStorageNumber,
        string calldata _newSimpleStorageName
    ) public {
        SimpleStorage mySimpleStorage = listSimpleStorage[_simpleStorageIndex];
        mySimpleStorage.addPerson(
            _newSimpleStorageName, 
            _newSimpleStorageNumber
        );
    }

    function sfGet (
        uint256 _simpleStorageIndex,
        string calldata _newSimpleStorageName
    ) public view returns(uint256){
        SimpleStorage mySimpleStorage = listSimpleStorage[_simpleStorageIndex];
        
        return mySimpleStorage.getFavoriteByName(_newSimpleStorageName);
    }

    function getLength() public view returns(uint256) {
        return listSimpleStorage.length;
    }
}
//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

// Import FIRST
import "./SimpleStorage.sol";

// if you use is{contract name} is like passing props

contract StorageFactory is SimpleStorage {
    
    // SimpleStorage[] public SimpleStorageArray;

    // function createSf()public{
    //     SimpleStorage simpleStorage = new SimpleStorage();
    //     SimpleStorageArray.push(simpleStorage);
    // }
    // function storeSf(uint256 _simpleStorageindex, uint256 _simpleStorageNum)public{
    // SimpleStorage(address(SimpleStorageArray[_simpleStorageindex])).stored(_simpleStorageNum);
    
    // }
    // function retrieveSf(uint256 _simpleStorageindex)public view returns(uint256){
    // return SimpleStorage(address(SimpleStorageArray[_simpleStorageindex])).retrival();
    
    // }






















    // function createStorage() public {
    //     // ✅ Use correct capitalization
    //     SimpleStorage simpleStorage = new SimpleStorage();
    //     simpleStorageArray.push(simpleStorage);
    // }

    
    // function sfstored(uint256 _simpleStorageIndex, uint256 _simpleStorageNum) public{
    //  SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).stored(_simpleStorageNum);
    // }

    // function retrival(uint256 _simpleStorageIndex) public view returns (uint256){
    //    return SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).retrival();

    // }
}


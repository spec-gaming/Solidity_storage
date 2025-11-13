// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract SimpleStorage{

    uint256  favouriteNumber;

    struct People{
        uint256 favouriteNumber;
        string name;
    }
    
    People[] public people;

    People public peeps = People({favouriteNumber:2, name:'spec'});

    function stored(uint256 _favouriteNumber)public{
        favouriteNumber = _favouriteNumber;
    }

    function retrival()public view returns(uint256 ){
        return favouriteNumber;
    }

    function addPerson(string memory _name, uint256 _favouriteNumber)public{
        people.push(People(_favouriteNumber , _name));
    }
}





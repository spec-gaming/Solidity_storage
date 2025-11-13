//SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

contract HelloStorage{

    string message;
    uint256 counter;
    uint256 favNum;

    function setMessage (string memory _message)public {
        message = _message;
    }

    function getMessage() public view returns(string memory){
        return message; 
    }

    function increment(uint256 _counter) public{
        counter = counter + _counter;
    }
    function decrement(uint256 _counter) public{
        counter = counter - _counter;
    }
    function getCount() public view returns(uint256 _counter){
        return counter;
    }

    mapping(address => uint256) public AddToAdd;

    function setFavoriteNum(uint256 _favNum) public{
        AddToAdd[msg.sender]= _favNum;
    }
    function getFavoriteNum()public view returns(uint256 ){
        return AddToAdd[msg.sender];
    }


    // struct Todo{
    //     string text;
    //     bool completed;
    // }
    // Todo[] public todos;
    // Todo public todo= Todo({text:'read solidity', completed:true, text:'sleep', completed:false});




}
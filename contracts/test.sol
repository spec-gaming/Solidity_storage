// SPDX-License-Identifier:MIT
pragma solidity 0.8.30;

contract stores{

    uint256 public number;

   struct Colors{ 
    uint256 myNum;
    string name;
   }

    Colors[] public color;
    mapping (uint256 => string) public toString;

    function addColor(string memory _name, uint256 _myNum)public{
        color.push(Colors(_myNum, _name));
        toString[_myNum] = _name;
    }

    function add(uint256 _number)public{
        number = _number;
    } 


    function addNum()public view returns(uint256){
        return number;
    }

}
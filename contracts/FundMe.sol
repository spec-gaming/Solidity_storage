// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;
    
import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

// interface AggregatorV3Interface {
//   function decimals() external view returns (uint8);

//   function description() external view returns (string memory);

//   function version() external view returns (uint256);

//   function getRoundData(
//     uint80 _roundId
//   ) external view returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);

//   function latestRoundData()
//     external
//     view
//     returns (uint80 roundId, int256 answer, uint256 startedAt, uint256 updatedAt, uint80 answeredInRound);

// }


contract FundMe{

    mapping(address => uint256) public AddrToNum;

     address public owner;
    constructor() {
      owner =  msg.sender;
    }
   

    function fund() public payable{
       uint256 minValue = 50 * 10 **8;
        require(getConversion(msg.value) >= minValue, "Minimun amount Requirement not satisfied");
    AddrToNum[msg.sender] += msg.value;
}
    function getVersion()public view returns(uint256){
    AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    return priceFeed.version();
    }

    function getPrice()public view returns(uint256){
    AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
     (, int256 answer, , , ) = priceFeed.latestRoundData();
     return uint(answer * 10000000000);
    }

    function getConversion(uint256 ethAmount)public view returns(uint256){
    uint256 ethPriceUsd =(getPrice() * ethAmount) / 1000000000000000000;
    return ethPriceUsd;
    }

    function withdraw() payable public {
        require(msg.sender == owner, 'you are not the owner');
        payable(owner).transfer(address(this).balance);
    }




    // function getAmount(uint256 _amount)public view returns(uint256){
    //     AggregatorV3Interface priceFeed = AggregatorV3Interface(0x694AA1769357215DE4FAC081bf1f309aDC325306);
    //     return priceFeed.latestRoundData();
        
    // }
}
//0x694AA1769357215DE4FAC081bf1f309aDC325306

